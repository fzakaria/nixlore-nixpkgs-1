From: "versality" <versality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keylight-cli: init at 1.0.0
Date: Wed, 29 Jan 2025 10:10:04 +0000
Message-ID: <371935.rc1933598227@nixpkgs.nixlore.dev>
In-Reply-To: <371935.rc1932886047@nixpkgs.nixlore.dev>
References: <371935@nixpkgs.nixlore.dev> <371935.rc1932886047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371935#discussion_r1933598227
X-GitHub-Login: versality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keylight-cli/package.nix b/pkgs/by-name/ke/keylight-cli/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "versality";
> +    repo = "keylight-cli";
> +    rev = "46ff8472f9544e16eea822bf274acf4a5cbedbe8";
> +    sha256 = "sha256-gzTvMBa7JVckxLnltlR5XOj6BBbfPXZei7Wj3f1n4Kw=";
> +  };
> +
> +  propagatedBuildInputs = [ babashka ];

done, adjusted.
