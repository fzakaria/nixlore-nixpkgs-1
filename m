From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: nightly-2025-01-25 -> nightly-2025-03-28
Date: Fri, 28 Mar 2025 14:51:53 +0000
Message-ID: <384323.rc2018830022@nixpkgs.nixlore.dev>
In-Reply-To: <384323.patch.3e77df99289a@nixpkgs.nixlore.dev>
References: <384323@nixpkgs.nixlore.dev> <384323.patch.3e77df99289a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384323#discussion_r2018830022
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/ruffle/package.nix b/pkgs/by-name/ru/ruffle/package.nix
> @@ -1,102 +1,77 @@
> [...]
> -  glib,
>    libxkbcommon,
>    openh264,
> -  darwin,
> +  writeShellApplication,
> +  curl,
> +  jq,
> +  nix-update,

Can you move those cosmetic changes to a specific commit? It is hard to review as is.
