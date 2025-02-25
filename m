From: "ddelabru" <ddelabru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] world-wall-clock: init at 0.1.4
Date: Tue, 25 Feb 2025 22:23:01 +0000
Message-ID: <306171.rc1970627050@nixpkgs.nixlore.dev>
In-Reply-To: <306171.rc1965901396@nixpkgs.nixlore.dev>
References: <306171@nixpkgs.nixlore.dev> <306171.rc1965901396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306171#discussion_r1970627050
X-GitHub-Login: ddelabru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/world-wall-clock/package.nix b/pkgs/by-name/wo/world-wall-clock/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pname = "world-wall-clock";
> +  version = "0.1.4";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "ddelabru";
> +    repo = pname;
> +    rev = "v${version}";

Changed `rev` to `tag`.
