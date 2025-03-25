From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pcodec: init at 0.4.2
Date: Tue, 25 Mar 2025 16:45:48 +0000
Message-ID: <392913.rc2012520287@nixpkgs.nixlore.dev>
In-Reply-To: <392913.rc2011086479@nixpkgs.nixlore.dev>
References: <392913@nixpkgs.nixlore.dev> <392913.rc2011086479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392913#discussion_r2012520287
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pcodec/default.nix b/pkgs/development/python-modules/pcodec/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    hash = "sha256-91p0eoVRzc9S8pHRhAlRey4k4jW9IMttiH+9Joh91IQ=";
> +  };
> +
> +  buildAndTestSubdir = "pco_python";
> +
> +  pyproject = true;
> +
> +  build-system = [

I assumed that we generally use `build-system` instead of `nativeBuildInputs`.

But it seems that's only supposed to be used for python dependencies. Updated.
