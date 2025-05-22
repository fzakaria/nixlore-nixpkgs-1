From: "linuxmobile" <linuxmobile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter329: Unable to build apk
Date: Thu, 22 May 2025 14:56:02 +0000
Message-ID: <395096.c2901543571@nixpkgs.nixlore.dev>
In-Reply-To: <395096@nixpkgs.nixlore.dev>
References: <395096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395096#issuecomment-2901543571
X-GitHub-Login: linuxmobile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You may need to modify the gradle version in your flutter configs

To which version? Gradle_7? could be more specific please?

edit: with gradle_7 I have the same:

```bash
● flutter run
Launching lib/main.dart on XT2171 3 in debug mode...
Running Gradle task 'assembleDebug'...                              7.3s
Error: Gradle task assembleDebug failed with exit code 1
```
