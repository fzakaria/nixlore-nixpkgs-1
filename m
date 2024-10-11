From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] webkitgtk: refactor top-level to deprecate default ABI version
Date: Fri, 11 Oct 2024 21:53:50 +0000
Message-ID: <345611.rc1797451222@nixpkgs.nixlore.dev>
In-Reply-To: <345611.patch.b9a93b632915@nixpkgs.nixlore.dev>
References: <345611@nixpkgs.nixlore.dev> <345611.patch.b9a93b632915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345611#discussion_r1797451222
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30847,7 +30842,6 @@ with pkgs;
>  
>    liferea = callPackage ../applications/networking/newsreaders/liferea {
>      libsoup = libsoup_3;

Same issue as with the font-manager.
