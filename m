From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xz-sourceEquivalence: init
Date: Mon, 01 Apr 2024 09:57:30 +0000
Message-ID: <300542.rc1546174736@nixpkgs.nixlore.dev>
In-Reply-To: <300542.rc1545960284@nixpkgs.nixlore.dev>
References: <300542@nixpkgs.nixlore.dev> <300542.rc1545960284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300542#discussion_r1546174736
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/sourceEquivalence/tester.nix b/pkgs/build-support/testers/sourceEquivalence/tester.nix
> @@ -0,0 +1,14 @@
> [...]
> +}:
> +
> +runCommand testName {
> +} ''
> +  touch "$out"
> +  mkdir -p tested/
> +  tar xvf ${src} -C tested/ &>/dev/null
> +  diff --brief --recursive --new-file --unified ${gitSource} tested/xz-5.6.1

I thought that it being a WIP would make it clear it's a WIP.
