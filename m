From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authy: remove
Date: Sun, 21 Apr 2024 16:42:20 +0000
Message-ID: <305268.r2013478677@nixpkgs.nixlore.dev>
In-Reply-To: <305268@nixpkgs.nixlore.dev>
References: <305268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305268#pullrequestreview-2013478677
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please also remove this:

```
./pkgs/test/config.nix:              tempAllow pkgs.authy "2.1.0" [ "electron-9.4.4" ];
```
