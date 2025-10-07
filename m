From: "ForgottenBeast" <ForgottenBeast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onionprobe: init at 1.4.0
Date: Tue, 07 Oct 2025 09:01:53 +0000
Message-ID: <418360.rc2409924789@nixpkgs.nixlore.dev>
In-Reply-To: <418360.rc2405815659@nixpkgs.nixlore.dev>
References: <418360@nixpkgs.nixlore.dev> <418360.rc2405815659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418360#discussion_r2409924789
X-GitHub-Login: ForgottenBeast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onionprobe/package.nix b/pkgs/by-name/on/onionprobe/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  fetchPypi,
> +}:
> +
> +python313Packages.buildPythonPackage rec {
> +  pname = "onionprobe";
> +  version = "1.4.0";
> +
> +  format = "wheel";

in my case I tried it but it breaks the build.
