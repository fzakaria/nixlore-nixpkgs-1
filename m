From: "supinie" <supinie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cnsprcy : 0.2.0 -> 0.3.2
Date: Tue, 01 Apr 2025 09:07:22 +0000
Message-ID: <395109.rc2022462591@nixpkgs.nixlore.dev>
In-Reply-To: <395109.rc2022380077@nixpkgs.nixlore.dev>
References: <395109@nixpkgs.nixlore.dev> <395109.rc2022380077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395109#discussion_r2022462591
X-GitHub-Login: supinie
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

I have sent a patchset upstream to include `Cargo.lock` alongside a minor version bump. Happy to have this merged for now, and can cut a new PR when the patch is merged.
