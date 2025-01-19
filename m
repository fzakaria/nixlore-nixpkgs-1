From: "arexon" <arexon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] regolith: init at 1.5.1
Date: Sun, 19 Jan 2025 11:45:02 +0000
Message-ID: <374961.rc1921534909@nixpkgs.nixlore.dev>
In-Reply-To: <374961.rc1921492593@nixpkgs.nixlore.dev>
References: <374961@nixpkgs.nixlore.dev> <374961.rc1921492593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374961#discussion_r1921534909
X-GitHub-Login: arexon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regolith/package.nix b/pkgs/by-name/re/regolith/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Bedrock-OSS";
> +    repo = pname;
> +    tag = version;
> +    hash = "sha256-gTEQ2hu581tD1I/3iLHzE/2nekAG49/M6V6QeqPhYsA=";
> +  };
> +
> +  doCheck = false;

They require network connection. I added a comment.
