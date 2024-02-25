From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddsmt: init at 2.0.3
Date: Sun, 25 Feb 2024 15:30:05 +0000
Message-ID: <291341.rc1501843784@nixpkgs.nixlore.dev>
In-Reply-To: <291341.rc1501818953@nixpkgs.nixlore.dev>
References: <291341@nixpkgs.nixlore.dev> <291341.rc1501818953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291341#discussion_r1501843784
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dd/ddsmt/package.nix b/pkgs/by-name/dd/ddsmt/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  version = "2.0.3";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "ddSMT";
> +    hash = "sha256-nmhEG4sUmgpgRUduVTtwDLGPJVKx+dEaPb+KjFRwV2Q=";
> +  };

I got rid of the `rec`, but I only hoisted `version` out of the derivation rather than `pname`, `version` and `src`. If that's not alright let me know.
