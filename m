From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] screenly-cli: 0.2.3 -> 0.2.4
Date: Fri, 01 Mar 2024 10:41:22 +0000
Message-ID: <292505.rc1508812029@nixpkgs.nixlore.dev>
In-Reply-To: <292505.patch.0f5c4e1f132e@nixpkgs.nixlore.dev>
References: <292505@nixpkgs.nixlore.dev> <292505.patch.0f5c4e1f132e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292505#discussion_r1508812029
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/screenly-cli/package.nix b/pkgs/by-name/sc/screenly-cli/package.nix
> @@ -7,31 +7,21 @@
> [...]
> +    hash = "sha256-DSeI7ddsdsb+DLVPRyqpvz6WIRFBBaWjYJHlFpN8SrY=";
>    };
>  
> -  cargoPatches = [
> -    # This patch introduces the Cargo.lock file, which was previously missing from the repository.
> -    # This can be removed at the next release of the Screenly CLI. The patch was introduced in
> -    # this PR: https://github.com/Screenly/cli/pull/139.
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
