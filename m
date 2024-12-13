From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aws-signing-helper: init at 1.3.0, 1.3.0 -> 1.4.0
Date: Fri, 13 Dec 2024 00:00:56 +0000
Message-ID: <361907.rc1883051776@nixpkgs.nixlore.dev>
In-Reply-To: <361907.patch.d01ff436dce8@nixpkgs.nixlore.dev>
References: <361907@nixpkgs.nixlore.dev> <361907.patch.d01ff436dce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361907#discussion_r1883051776
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-signing-helper/package.nix b/pkgs/by-name/aw/aws-signing-helper/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    repo = "rolesanywhere-credential-helper";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-vY8ZJnNV5xt8qxp2sCLYoavcggjS/+LHJysREtCgCJE=";
> +  };
> +  vendorHash = "sha256-QKKgBIocJoGbfs78PxNBLBi4KTDPtSuhzvsb6OBhNWQ=";
> +
> +  checkPhase = ''
> +    export SHELL=${bash}/bin/bash

`runHook preCheck`
