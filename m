From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: use upstream's default cryptographic algorithms
Date: Wed, 05 Jun 2024 10:52:29 +0000
Message-ID: <316934.rc1627506040@nixpkgs.nixlore.dev>
In-Reply-To: <316934.patch.d09182222cea@nixpkgs.nixlore.dev>
References: <316934@nixpkgs.nixlore.dev> <316934.patch.d09182222cea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316934#discussion_r1627506040
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -457,22 +434,8 @@ in
> [...]
> -
> -                Defaults to recommended settings from both
> -                <https://stribika.github.io/2015/01/04/secure-secure-shell.html>
> -                and
> -                <https://infosec.mozilla.org/guidelines/openssh#modern-openssh-67>
> -              '';
> +              default = null;
> +              description = "Allowed ciphers. null will use upstream's defaults.";

```suggestion
              description = "Allowed ciphers. `null` uses upstream's default.";
```
