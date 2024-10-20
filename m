From: "sbancuz" <sbancuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wgpu-native: init at 22.1.0.5
Date: Sun, 20 Oct 2024 12:38:07 +0000
Message-ID: <348084.rc1807807154@nixpkgs.nixlore.dev>
In-Reply-To: <348084.rc1807750870@nixpkgs.nixlore.dev>
References: <348084@nixpkgs.nixlore.dev> <348084.rc1807750870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348084#discussion_r1807807154
X-GitHub-Login: sbancuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wg/wgpu-native/package.nix b/pkgs/by-name/wg/wgpu-native/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +        CoreServices
> +        QuartzCore
> +        AppKit
> +      ]
> +    );
> +
> +  LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
> +  doCheck = false;

You are right, since it's my first package I used an old pr for this package as a template and just left it there. Right now I'm trying to see if they run succesfully because they might use the GPU
