From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Rename nixfmt to nixfmt-classic
Date: Tue, 02 Apr 2024 18:44:17 +0000
Message-ID: <300468.rc1548392436@nixpkgs.nixlore.dev>
In-Reply-To: <300468.patch.69752c4d5b43@nixpkgs.nixlore.dev>
References: <300468@nixpkgs.nixlore.dev> <300468.patch.69752c4d5b43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300468#discussion_r1548392436
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -845,6 +845,7 @@ mapAliases ({
>    nix_2_4 = nixVersions.nix_2_4;
>    nix_2_5 = nixVersions.nix_2_5;
>    nix_2_6 = nixVersions.nix_2_6;
> +  nixfmt = lib.warn "nixfmt was renamed to nixfmt-classic. The nixfmt attribute will be used for the new RFC 166-style formatter in the future." nixfmt-classic; # Added 2024-03-31

```suggestion
  nixfmt = lib.warn "nixfmt was renamed to nixfmt-classic. The nixfmt attribute may be used for the new RFC 166-style formatter in the future, which is currently available as nixfmt-rfc-style" nixfmt-classic; # Added 2024-03-31
```
