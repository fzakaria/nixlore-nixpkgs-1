From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tinymist: 0.11.13 -> 0.11.14
Date: Fri, 12 Jul 2024 08:09:01 +0000
Message-ID: <325275.rc1675481733@nixpkgs.nixlore.dev>
In-Reply-To: <325275.rc1669629905@nixpkgs.nixlore.dev>
References: <325275@nixpkgs.nixlore.dev> <325275.rc1669629905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325275#discussion_r1675481733
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1372,6 +1372,7 @@ mapAliases ({
>    trustedGrub-for-HP = throw "trustedGrub-for-HP has been removed, because it is not maintained upstream anymore"; # Added 2023-05-10
>    tvbrowser-bin = tvbrowser; # Added 2023-03-02
>    typst-fmt = typstfmt; # Added 2023-07-15
> +  typst-preview = throw "The features of this program have been consolidated to 'tinymist', an all-in-one language server for typst"; # Added 2024-07-07

Done !
