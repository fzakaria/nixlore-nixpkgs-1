From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: Add meta.tests
Date: Fri, 06 Jun 2025 23:50:41 +0000
Message-ID: <413892.rc2133081854@nixpkgs.nixlore.dev>
In-Reply-To: <413892.patch.a3c1ac6af039@nixpkgs.nixlore.dev>
References: <413892@nixpkgs.nixlore.dev> <413892.patch.a3c1ac6af039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413892#discussion_r2133081854
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/meta.nix b/nixos/modules/misc/meta.nix
> @@ -81,8 +139,51 @@ in
> [...]
> +      tests = lib.mkOption {
> +        type = testsType;
> +        description = ''
> +          Tests for particular modules.
> +
> +          Definitions are tied to the location of the module, so the definition syntax is distinct from the option value format.
> +
> +          Example definition:

```suggestion
          For example, this definition:
```
