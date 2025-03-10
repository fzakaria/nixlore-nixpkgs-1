From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pdisk: Modernise, fix build, 0.9 -> 0.10
Date: Mon, 10 Mar 2025 14:27:11 +0000
Message-ID: <388480.rc1987404820@nixpkgs.nixlore.dev>
In-Reply-To: <388480.rc1986952443@nixpkgs.nixlore.dev>
References: <388480@nixpkgs.nixlore.dev> <388480.rc1986952443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388480#discussion_r1987404820
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdisk/package.nix b/pkgs/by-name/pd/pdisk/package.nix
> @@ -41,30 +39,30 @@ stdenv.mkDerivation rec {
>        url = "https://aur.archlinux.org/cgit/aur.git/plain/linux_strerror.patch?h=pdisk&id=d0c930ea8bcac008bbd0ade1811133a625caea54";
>        sha256 = "sha256-HGJIS+vTn6456KtaETutIgTPPBm2C9OHf1anG8yaJPo=";
>      })
> +
> +    # Fix missing includes on Linux
> +    ./cmdline.patch

I don't know where I'd have to send that since Apple doesn't seem to watch the PR sections of their repos, and I'm p sure they only maintain them for license compliance reasons or smth in the first place. I'm not confident that opening a PR on the repo will go anywhere.
