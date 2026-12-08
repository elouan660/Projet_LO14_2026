#import "@local/student:0.1.0": *
#import "@preview/cetz:0.5.3": *
#show: doc => student(doc, "Elouan Deschamps & Gabriel Dosne", "", title: "Rapport 1 Projet LO14", "CC-BY")

Le projet consiste en un script bash unique qui va interagir avec des fichiers.
La structure des fichiers se fait comme ci-après: 
#image("img/tree.png")
Notre script principal se compose de 4 sections:
-  Fonctions d' "aide": fonctions utilisées dans d'autres fonctions
- Fonctions utilisateurs: fonctions que les utilisateurs utiliserons
- Fonctions administratrices: fonctions que seuls les admins peuvent utiliser
- Boucle principale (REPL): Le "shell" qui permet à l'utilisateur ou à l'administrateur d'entrer des commandes
\ \ \ \ \ \ \
Notre programme utilise des fichiers pour accomplir plusieurs fonctions:
- users/users: contient la liste de tous les utilisateurs du réseau, il suit la syntaxe suivante: `login:sha256(mdp):prenom:nom`, on compte ajouter des informations supplémentaires qui viendront après le nom de famille
- users/conndb: contient la liste des utilisateurs connectés, il utilise la syntaxe suivante: `id:login:machine;date_de_connexion`
- vms/machine: chaque machine virtuelle possède son fichier, le contenu du fichier indique quel utilisateur peut utiliser cette machine. Il utilise la syntaxe suivante: `login1:login2:...:loginn` ou `*`(indique que n'importe quel utilisateur peut s'y connecter)
- msg/message: Le nom du fichier indique le destinataire et suit le format suivant: `id:login:machine` ou `*:login:*`, seuls les utilisateurs qui correspondent aux trois paramètres lirons le message. Le contenu du fichier suit la syntaxe suivante: ```
expéditeur@machine1 wrote you a message at [date et heure]LINEFEED
[message]LINEFEED

```
