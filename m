From: "vpochapuis" <vpochapuis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ldproxy: init at 0.31.4
Date: Sun, 07 Apr 2024 04:44:54 +0000
Message-ID: <301890.rc1554814932@nixpkgs.nixlore.dev>
In-Reply-To: <301890.rc1554813195@nixpkgs.nixlore.dev>
References: <301890@nixpkgs.nixlore.dev> <301890.rc1554813195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301890#discussion_r1554814932
X-GitHub-Login: vpochapuis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ldproxy/package.nix b/pkgs/by-name/ld/ldproxy/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    udev
> +  ];

Thank you I will try to remove those and test.
The original reason for its presence is that I simply reproduced the original PR, I should have tried more to understand it to avoid this issue.
