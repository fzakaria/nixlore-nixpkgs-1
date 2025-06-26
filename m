From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: use finalAttrs, cleanup
Date: Thu, 26 Jun 2025 13:28:34 +0000
Message-ID: <420172.rc2169079001@nixpkgs.nixlore.dev>
In-Reply-To: <420172.rc2168696051@nixpkgs.nixlore.dev>
References: <420172@nixpkgs.nixlore.dev> <420172.rc2168696051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420172#discussion_r2169079001
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvidia-container-toolkit/package.nix b/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
> @@ -76,13 +76,10 @@ buildGoModule rec {
>    ldflags = [
>      "-extldflags=-Wl,-z,lazy" # May be redunandant, cf. `man ld`: "Lazy binding is the default".
>      "-s" # "disable symbol table"
> -    "-w" # "disable DWARF generation"

Let me know if there are any other non-obvious changes. :)
