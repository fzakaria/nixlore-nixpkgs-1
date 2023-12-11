From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] subtitlecomposer: init at 0.8.0
Date: Mon, 11 Dec 2023 11:29:46 +0000
Message-ID: <273272.rc1422334521@nixpkgs.nixlore.dev>
In-Reply-To: <273272.patch.bcc708ed6ec9@nixpkgs.nixlore.dev>
References: <273272@nixpkgs.nixlore.dev> <273272.patch.bcc708ed6ec9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273272#discussion_r1422334521
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/subtitlecomposer/package.nix b/pkgs/by-name/su/subtitlecomposer/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    domain = "invent.kde.org";
> +    owner = "multimedia";
> +    repo = "subtitlecomposer";
> +    rev = "v${version}";
> +    sha256 = "sha256-RKS3VTtpxnox0hzessMHmoGPpT+Ho0b3fxtQMGw9OrM=";
> +  };
> +
> +  nativeBuildInputs = [ cmake extra-cmake-modules ];

I'm surprised to not see `wrapQtAppsHook`
