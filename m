From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.docling-parse: init at 2.0.2
Date: Thu, 07 Nov 2024 16:45:12 +0000
Message-ID: <353183.rc1833015925@nixpkgs.nixlore.dev>
In-Reply-To: <353183.rc1831451666@nixpkgs.nixlore.dev>
References: <353183@nixpkgs.nixlore.dev> <353183.rc1831451666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353183#discussion_r1833015925
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/docling-parse/default.nix b/pkgs/development/python-modules/docling-parse/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +  dontUseCmakeConfigure = true;
> +
> +  build-system = [
> +    cmake
> +    poetry-core
> +    pybind11
> +    pkg-config

It works when it is in `buildInputs`. I guess it can stay there?
