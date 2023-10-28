From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linode-cli: 5.26.1 -> 5.45.0
Date: Sat, 28 Oct 2023 06:05:45 +0000
Message-ID: <263074.rc1375180313@nixpkgs.nixlore.dev>
In-Reply-To: <263074.patch.d200fd643067@nixpkgs.nixlore.dev>
References: <263074@nixpkgs.nixlore.dev> <263074.patch.d200fd643067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263074#discussion_r1375180313
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/linode-cli/default.nix b/pkgs/tools/virtualization/linode-cli/default.nix
> @@ -8,13 +8,16 @@
> [...]
>  let
> -  sha256 = "0r5by5d6wr5zbsaj211s99qg28nr7wm8iri6jxnksx5b375dah6g";
> +  sha256 = "0i73j518jzwp89n9g8qdfp9jnm6syn0sdc1k9hmf0qkk6lazwhi7";
>    # specVersion taken from: https://www.linode.com/docs/api/openapi.yaml at `info.version`.
> -  specVersion = "4.140.0";
> -  specSha256 = "0ay54m4aa8bmmpjc7s66rfzqzk4w25h48b9a665y29g67ybb432g";
> +  specVersion = "4.166.0";
> +  specSha256 = "0s6kvbdd68bddv0fw72l18nmhci0lac7idw5abch5z7jvm10lk5d";

ditto
