From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] foot: misc improvements / fixes
Date: Wed, 31 Jan 2024 18:51:33 +0000
Message-ID: <285325.rc1473315329@nixpkgs.nixlore.dev>
In-Reply-To: <285325.rc1473300052@nixpkgs.nixlore.dev>
References: <285325@nixpkgs.nixlore.dev> <285325.rc1473300052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285325#discussion_r1473315329
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/foot/default.nix b/pkgs/applications/terminal-emulators/foot/default.nix
> @@ -165,10 +165,10 @@ stdenv.mkDerivation {
>      meson configure -Db_pgo=generate
>      ninja
>      # make sure there is _some_ profiling data on all binaries
> +    ninja test

done.
