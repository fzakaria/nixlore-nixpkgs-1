From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keycloak: add realmFiles option
Date: Mon, 22 Jul 2024 13:21:16 +0000
Message-ID: <273833.c2242948067@nixpkgs.nixlore.dev>
In-Reply-To: <273833@nixpkgs.nixlore.dev>
References: <273833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273833#issuecomment-2242948067
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For example

```
systemd.tmpfiles.rules = [
  "L+ /run/keycloak/data/import/myrealm.json - - - - "${pkgs.writeText "myrealm.json" builtins.toJSON realmJSON}"
];
```
