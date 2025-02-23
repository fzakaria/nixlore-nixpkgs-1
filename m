From: "codebam" <codebam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tenderly: init at 1.6.5
Date: Sun, 23 Feb 2025 02:54:51 +0000
Message-ID: <383394.rc1966654871@nixpkgs.nixlore.dev>
In-Reply-To: <383394.rc1966625319@nixpkgs.nixlore.dev>
References: <383394@nixpkgs.nixlore.dev> <383394.rc1966625319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383394#discussion_r1966654871
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tenderly-cli/package.nix b/pkgs/by-name/te/tenderly-cli/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Tenderly";
> +    repo = "tenderly-cli";
> +    tag = "v${version}";
> +    hash = "sha256-7l6Od/U8vVZ1oKlmvMAUBQIT78aYwf7q3IjTbpmw1Nk=";
> +  };
> +
> +  doCheck = false;

idk I think there's something wrong with `lix` right now because it took 5 or 10 tries to build with tests enabled. built first try with them disabled.
