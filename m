From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add onelogin and onelogin-aws-assume-role python libraries
Date: Fri, 11 Apr 2025 14:49:49 +0000
Message-ID: <397946.rc2039704461@nixpkgs.nixlore.dev>
In-Reply-To: <397946.patch.67ce8f8157cb@nixpkgs.nixlore.dev>
References: <397946@nixpkgs.nixlore.dev> <397946.patch.67ce8f8157cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397946#discussion_r2039704461
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onelogin/default.nix b/pkgs/development/python-modules/onelogin/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "onelogin";
> +    repo = "onelogin-python-sdk";
> +    rev = version;
> +    hash = "sha256-4REMLFMVDTEu0BpxhlF8nfXGLW8/UwoejXVT4P7jTuo=";
> +  };
> +
> +  sourceRoot = "${src.name}";

same question as above
