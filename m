From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: drop poetry2nix
Date: Wed, 25 Oct 2023 11:57:15 +0000
Message-ID: <263308.rc1371618310@nixpkgs.nixlore.dev>
In-Reply-To: <263308.patch.b6958acdab93@nixpkgs.nixlore.dev>
References: <263308@nixpkgs.nixlore.dev> <263308.patch.b6958acdab93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263308#discussion_r1371618310
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -597,6 +597,7 @@ mapAliases ({
>    nix_2_4 = nixVersions.nix_2_4;
>    nix_2_5 = nixVersions.nix_2_5;
>    nix_2_6 = nixVersions.nix_2_6;
> +  nixops = throw "'nixops' has been removed. Please use 'nixops_unstable' for the time being.";

```suggestion
  nixops = throw "'nixops' has been removed. Please use 'nixops_unstable' for the time being."; # Added 2023-10-26
```
