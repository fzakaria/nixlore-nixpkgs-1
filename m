From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] valeStyles: init
Date: Fri, 19 Apr 2024 13:50:14 +0000
Message-ID: <301204.rc1572410061@nixpkgs.nixlore.dev>
In-Reply-To: <301204.rc1550994671@nixpkgs.nixlore.dev>
References: <301204@nixpkgs.nixlore.dev> <301204.rc1550994671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301204#discussion_r1572410061
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/vale/default.nix b/pkgs/tools/text/vale/default.nix
> @@ -26,6 +34,16 @@ buildGoModule rec {
>    # Tests require network access
>    doCheck = false;
>  
> +  passthru.withStyles = selector: symlinkJoin {

Good catch! Yes, it makes sense, I've removed the data output.
