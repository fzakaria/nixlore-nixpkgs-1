From: "tmuehlbacher" <tmuehlbacher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polkit: 123 -> 124
Date: Mon, 11 Mar 2024 20:01:33 +0000
Message-ID: <295087.rc1520360874@nixpkgs.nixlore.dev>
In-Reply-To: <295087.rc1520309744@nixpkgs.nixlore.dev>
References: <295087@nixpkgs.nixlore.dev> <295087.rc1520309744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295087#discussion_r1520360874
X-GitHub-Login: tmuehlbacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/polkit/default.nix b/pkgs/development/libraries/polkit/default.nix
> @@ -58,6 +57,12 @@ stdenv.mkDerivation rec {
>        url = "https://gitlab.freedesktop.org/polkit/polkit/-/commit/7ba07551dfcd4ef9a87b8f0d9eb8b91fabcb41b3.patch";
>        sha256 = "ebbLILncq1hAZTBMsLm+vDGw6j0iQ0crGyhzyLZQgKA=";
>      })
> +
> +    # FIXME: Fixes build for version 124, remove after next release

Another question about the other patch that is pulled from gitlab.freedesktop.org: Should this be pulled into the repo locally? I don't think that the gitlab instance is going anywhere in the next while but maybe the archived project could be removed eventually? (I don't know any plans from upstream)
