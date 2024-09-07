From: "TudbuT" <TudbuT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spl: init at 0.3.2
Date: Sat, 07 Sep 2024 08:41:17 +0000
Message-ID: <340203.rc1748010374@nixpkgs.nixlore.dev>
In-Reply-To: <340203.rc1747850792@nixpkgs.nixlore.dev>
References: <340203@nixpkgs.nixlore.dev> <340203.rc1747850792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340203#discussion_r1748010374
X-GitHub-Login: TudbuT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spl/package.nix b/pkgs/by-name/sp/spl/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  version = "0.3.1";
> +  src = pkgs.fetchgit {
> +    url = "https://git.tudbut.de/tudbut/spl";
> +    rev = "v${version}";
> +    hash = "sha256-Bj3voUwyqUWg1f86l/Vob+kb5jJUZmf0ZG9IxyYjgh0=";
> +  };
> +in
> +pkgs.rustPlatform.buildRustPackage {

Interesting! I did originally use rec, but a friend had told me it was slow and not recommended for nixpkgs. I assume they were wrong then?

Anyways, I'll fix it shortly.
