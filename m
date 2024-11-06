From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kindle Comic Converter (kcc) : 5.5.1 -> 7.3.3
Date: Wed, 06 Nov 2024 12:57:11 +0000
Message-ID: <323382.rc1830976730@nixpkgs.nixlore.dev>
In-Reply-To: <323382.patch.3dac6fb3618c@nixpkgs.nixlore.dev>
References: <323382@nixpkgs.nixlore.dev> <323382.patch.3dac6fb3618c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323382#discussion_r1830976730
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mozjpeg_lossless_optimization/default.nix b/pkgs/development/python-modules/mozjpeg_lossless_optimization/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    sha256 = "sha256-cl2Ydy6UP8oYsIAcuU5kXEd/9S5WrQsnvdt23fCRyj4=";
> +  };
> +
> +  # This package needs cmake, but it is not the default builder
> +  dontUseCmakeConfigure = true;
> +
> +  nativeBuildInputs = [
> +    mozjpeg

likely should be in buildInputs
