From: "michelealbrigo" <michelealbrigo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_teams-for-linux_1.4.27_=E2=86=92_1.7.4?=
Date: Thu, 29 Aug 2024 13:54:53 +0000
Message-ID: <322636.c2317733329@nixpkgs.nixlore.dev>
In-Reply-To: <322636@nixpkgs.nixlore.dev>
References: <322636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322636#issuecomment-2317733329
X-GitHub-Login: michelealbrigo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumping this up, because since today, unstable is not building anymore with teams-on-linux package, because it carries version 29.4.6 of electron, now marked as EOL.

```
Known issues:
        - Electron version 29.4.6 is EOL
```

Workaround available by permitting it as insecure package.
_Edit: workaround not working around for me: package does not build. I disabled the package and went to Thunderbird + OWL in the meantime_
