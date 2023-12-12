From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xyce: 7.6.0 -> 7.7.0
Date: Tue, 12 Dec 2023 08:46:20 +0000
Message-ID: <272697.rc1423651939@nixpkgs.nixlore.dev>
In-Reply-To: <272697.rc1423036771@nixpkgs.nixlore.dev>
References: <272697@nixpkgs.nixlore.dev> <272697.rc1423036771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272697#discussion_r1423651939
X-GitHub-Login: fedeinthemix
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

There was a discussion about building the documentation here
https://groups.google.com/g/xyce-users/c/MxeViRo8CT4/m/ppCY7ePLEAAJ
The LaTeX class is not distributed outside of SANDIA. The images are organizations logo which are not distributed freely by organizations.

I'll put a link to the above link.
