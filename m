From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.rucio: init at 32.8.6
Date: Wed, 04 Jun 2025 22:06:16 +0000
Message-ID: <410379.rc2127521722@nixpkgs.nixlore.dev>
In-Reply-To: <410379.patch.ff8ec41663b6@nixpkgs.nixlore.dev>
References: <410379@nixpkgs.nixlore.dev> <410379.patch.ff8ec41663b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410379#discussion_r2127521722
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rucio/package.nix b/pkgs/by-name/ru/rucio/package.nix
> @@ -0,0 +1,7 @@
> +{ python312Packages }:

Per [pkgs/by-name/README.md section "Changing implicit attribute defaults"](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#changing-implicit-attribute-defaults), such customisation should be specified in `pkgs/top-level/all-packages.nix` instead of hard-coding in the `<pkg>.override` interface.
```suggestion
{ python3Packages }:
```
