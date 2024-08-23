From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_gcalcli:_Runtime_error_=E2=80=9CNo_module_named_'google.api?= =?utf-8?q?=5Fcore'=E2=80=9D?=
Date: Fri, 23 Aug 2024 23:33:42 +0000
Message-ID: <326353.c2307925158@nixpkgs.nixlore.dev>
In-Reply-To: <326353@nixpkgs.nixlore.dev>
References: <326353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326353#issuecomment-2307925158
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is simply a problem with how `nix-shell` works. Its supposed use is for a development environment.

So these instructions are just wrong?

```console
$ gcalcli
The program 'gcalcli' is not in your PATH. You can make it available in an
ephemeral shell by typing:
  nix-shell -p gcalcli
```

> Use `nix run` instead.

I assume this isn’t what you expect to happen:

```console
$ nix run gcalcli
error: experimental Nix feature 'nix-command' is disabled; use '--extra-experimental-features nix-command' to override
```
