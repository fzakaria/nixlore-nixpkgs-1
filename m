From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainer: update astindev
Date: Sat, 15 Jun 2024 08:32:17 +0000
Message-ID: <319788.c2169208841@nixpkgs.nixlore.dev>
In-Reply-To: <319788@nixpkgs.nixlore.dev>
References: <319788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319788#issuecomment-2169208841
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you will also need to update all packages that you maintain

eg 
```
  at /home/kirillvr/.cache/nixpkgs-review/pr-319788/nixpkgs/pkgs/applications/editors/vscode/extensions/default.nix:1294:27:

         1293|           license = lib.licenses.asl20;
         1294|           maintainers = [ lib.maintainers.astindev ];
             |                           ^
         1295|         };

```
