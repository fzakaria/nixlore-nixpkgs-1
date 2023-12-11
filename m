From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xyce: 7.6.0 -> 7.7.0
Date: Mon, 11 Dec 2023 19:38:36 +0000
Message-ID: <272697.rc1423036771@nixpkgs.nixlore.dev>
In-Reply-To: <272697.patch.344d4e77da0a@nixpkgs.nixlore.dev>
References: <272697@nixpkgs.nixlore.dev> <272697.patch.344d4e77da0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272697#discussion_r1423036771
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/xyce/default.nix b/pkgs/applications/science/electronics/xyce/default.nix
> @@ -156,8 +156,10 @@ stdenv.mkDerivation rec {
>        "doc/Reference_Guide/Xyce_RG"
>        "doc/Release_Notes/Release_Notes_${lib.versions.majorMinor version}/Release_Notes_${lib.versions.majorMinor version}")
>  
> -    # Release notes refer to an image not in the repo.
> -    sed -i -E 's/\\includegraphics\[height=(0.5in)\]\{snllineblubrd\}/\\mbox\{\\rule\{0mm\}\{\1\}\}/' ''${docFiles[2]}.tex
> +    # Release notes refer to 4 images not in the repo.

Please link an upstream issue here
