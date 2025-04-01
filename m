From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cnsprcy : 0.2.0 -> 0.3.2
Date: Tue, 01 Apr 2025 08:18:26 +0000
Message-ID: <395109.rc2022380077@nixpkgs.nixlore.dev>
In-Reply-To: <395109.patch.2d41bd05c2b7@nixpkgs.nixlore.dev>
References: <395109@nixpkgs.nixlore.dev> <395109.patch.2d41bd05c2b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395109#discussion_r2022380077
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cn/cnsprcy/package.nix b/pkgs/by-name/cn/cnsprcy/package.nix
> @@ -1,33 +1,51 @@
> [...]
> -    hash = "sha256-f+DauSU4bT3EljY8/ig7jLnUgyDPEo2NSBQcPN0iKx0=";
> +    rev = "v0.3.0";
> +    hash = "sha256-OBNl2ZZi1jmJjJvzCwaIN9DSYjGaEo0g4o7/vVOF5aQ=";
>    };
>  
> -  useFetchCargoVendor = true;
> -  cargoHash = "sha256-lPTufjKOXMvPy+cP1UyVCTfRXkOmzZqDR6yraIgk+Dg=";
> +  cargoLock = {

We can add a comment here that upstream no longer includes the lockfile, which could be an issue we can raise with them later on.
