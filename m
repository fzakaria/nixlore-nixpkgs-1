From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: use finalAttrs, cleanup
Date: Thu, 26 Jun 2025 10:03:10 +0000
Message-ID: <420172.rc2168696051@nixpkgs.nixlore.dev>
In-Reply-To: <420172.patch.52b1656a798a@nixpkgs.nixlore.dev>
References: <420172@nixpkgs.nixlore.dev> <420172.patch.52b1656a798a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420172#discussion_r2168696051
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvidia-container-toolkit/package.nix b/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
> @@ -76,13 +76,10 @@ buildGoModule rec {
>    ldflags = [
>      "-extldflags=-Wl,-z,lazy" # May be redunandant, cf. `man ld`: "Lazy binding is the default".
>      "-s" # "disable symbol table"
> -    "-w" # "disable DWARF generation"

Why?
Please explain non-obvious changes.
