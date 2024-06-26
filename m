From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binaryninja: init at 4.0.0
Date: Wed, 26 Jun 2024 18:30:55 +0000
Message-ID: <322496.rc1655350966@nixpkgs.nixlore.dev>
In-Reply-To: <322496.patch.04fda2b9a042@nixpkgs.nixlore.dev>
References: <322496@nixpkgs.nixlore.dev> <322496.patch.04fda2b9a042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322496#discussion_r1655350966
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/binary-ninja/package.nix b/pkgs/by-name/bi/binary-ninja/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +    src = fetchurl {
> +      url = "https://web.archive.org/web/20240625203027/https://cdn.binary.ninja/installers/binaryninja_free_linux.zip";
> +      hash = "sha256-Q9CR3UVPzFzCHFrMxIdGrQ0RqL0L566MBZnGG/3nOB4=";
> +    };
> +
> +    nativeBuildInputs = [
> +        unzip
> +        autoPatchelfHook

Indentation is inconsistent.  We use two spaces for Nix code.
