From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.docling-parse: init at 2.0.2
Date: Thu, 07 Nov 2024 09:44:30 +0000
Message-ID: <353183.rc1832368451@nixpkgs.nixlore.dev>
In-Reply-To: <353183.rc1831451666@nixpkgs.nixlore.dev>
References: <353183@nixpkgs.nixlore.dev> <353183.rc1831451666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353183#discussion_r1832368451
X-GitHub-Login: GaetanLepage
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

Maybe, try to put it in `buildInputs`. If it's not working, then have it in `nativeBuildInputs`.
Anyway, I am pretty sure that it doesn't belong in `build-system`.
