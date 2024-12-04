From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] aws-signing-helper: init at 1.3.0
Date: Wed, 04 Dec 2024 22:28:37 +0000
Message-ID: <361853.rc1870365206@nixpkgs.nixlore.dev>
In-Reply-To: <361853.r2480043404@nixpkgs.nixlore.dev>
References: <361853@nixpkgs.nixlore.dev> <361853.r2480043404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361853#discussion_r1870365206
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-signing-helper/package.nix b/pkgs/by-name/aw/aws-signing-helper/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    owner = "aws";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1488l381449b4z3y5zyj121drax1v0ib0xhsmdy1prsmfck1k3xx";
> +  };
> +  vendorHash = "sha256-QKKgBIocJoGbfs78PxNBLBi4KTDPtSuhzvsb6OBhNWQ=";
> +
> +  meta = with lib; {

`with lib` is deprecated #208242
