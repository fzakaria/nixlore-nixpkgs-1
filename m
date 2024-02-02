From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] badwolf: 1.2.2 -> 1.3.0
Date: Fri, 02 Feb 2024 05:17:37 +0000
Message-ID: <269354.rc1475549073@nixpkgs.nixlore.dev>
In-Reply-To: <269354.patch.cdbd36d59704@nixpkgs.nixlore.dev>
References: <269354@nixpkgs.nixlore.dev> <269354.patch.cdbd36d59704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269354#discussion_r1475549073
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/badwolf/default.nix b/pkgs/applications/networking/browsers/badwolf/default.nix
> @@ -1,38 +1,37 @@
> [...]
> +  nativeBuildInputs = [ pkg-config ninja ed ];
> +
> +  buildInputs = [ webkitgtk libxml2 ];
>  
>    meta = with lib; {
>      description = "Minimalist and privacy-oriented WebKitGTK+ browser";
>      homepage = "https://hacktivis.me/projects/badwolf";
>      license = licenses.bsd3;

Upstream also ships `cc-by-sa-40` in their repository. See https://hacktivis.me/git/badwolf/file/LICENSES/CC-BY-SA-4.0.txt.html
