From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aws-signing-helper: init at 1.3.0, 1.3.0 -> 1.4.0
Date: Thu, 05 Dec 2024 10:24:20 +0000
Message-ID: <361907.rc1871105551@nixpkgs.nixlore.dev>
In-Reply-To: <361907.patch.d01ff436dce8@nixpkgs.nixlore.dev>
References: <361907@nixpkgs.nixlore.dev> <361907.patch.d01ff436dce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361907#discussion_r1871105551
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-signing-helper/package.nix b/pkgs/by-name/aw/aws-signing-helper/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  pname = "aws-signing-helper";
> +  version = "1.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "aws";
> +    repo = "rolesanywhere-credential-helper";
> +    rev = "refs/tags/v${version}";
> +    sha256 = "sha256-1488l381449b4z3y5zyj121drax1v0ib0xhsmdy1prsmfck1k3xx";

`hash = "sha256-1488l381449b4z3y5zyj121drax1v0ib0xhsmdy1prsmfck1k3xx"`
