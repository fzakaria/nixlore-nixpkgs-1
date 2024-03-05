From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6 KMail fails to find akonadi_control
Date: Tue, 05 Mar 2024 07:54:32 +0000
Message-ID: <292450.c1978154007@nixpkgs.nixlore.dev>
In-Reply-To: <292450@nixpkgs.nixlore.dev>
References: <292450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292450#issuecomment-1978154007
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900, I just tried https://github.com/NixOS/nixpkgs/pull/292506, that arrived in nix-os unstable, it didn't help. Akonadi is still down.

kmail2 6.0.0 (24.02.0):

![image](https://github.com/NixOS/nixpkgs/assets/1798101/8d69bc05-f4c9-4596-bd85-6e083c6ade82)


Akonadiconsole said:

```
org.kde.pim.akonadicore: Unable to execute akonadi_control, falling back to D-Bus auto-launch
org.kde.pim.akonadicore: Unable to execute akonadi_control, falling back to D-Bus auto-launch
org.kde.pim.akonadicore: Unable to execute akonadi_control, falling back to D-Bus auto-launch
Please register the custom scheme 'cid' via QWebEngineUrlScheme::registerScheme() before installing the custom scheme handler.
QSqlDatabase: QMYSQL driver not loaded
QSqlDatabase: available drivers: QMARIADB QMYSQL QSQLITE QODBC QPSQL
```
