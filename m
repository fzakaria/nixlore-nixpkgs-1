From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] wivrn: init at 0.15
Date: Sat, 11 May 2024 15:01:07 +0000
Message-ID: <299830.rc1597461552@nixpkgs.nixlore.dev>
In-Reply-To: <299830.r2051218692@nixpkgs.nixlore.dev>
References: <299830@nixpkgs.nixlore.dev> <299830.r2051218692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299830#discussion_r1597461552
X-GitHub-Login: Pandapip1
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

I'd would like it if the client build was enabled and put in a seperate output, but I wouldn't consider this a blocker.
