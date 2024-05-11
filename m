From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] wivrn: init at 0.15
Date: Sat, 11 May 2024 15:13:52 +0000
Message-ID: <299830.rc1597463209@nixpkgs.nixlore.dev>
In-Reply-To: <299830.rc1597461552@nixpkgs.nixlore.dev>
References: <299830@nixpkgs.nixlore.dev> <299830.rc1597461552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299830#discussion_r1597463209
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +    vulkan-headers
> +    vulkan-loader
> +    vulkan-tools
> +    x264
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "WIVRN_BUILD_CLIENT" false)

Indeed, not a blocker. The PC test client build seems to be an internal artifact and is absolutely not relevant for the server part, and is therefore out of scope for this PR.
