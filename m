From: "amdlift" <amdlift@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lichii: init at 457
Date: Fri, 11 Dec 2026 20:07:51 +0000
Message-ID: <596440.rc4893264877@nixpkgs.nixlore.dev>
In-Reply-To: <596440.rc4877404502@nixpkgs.nixlore.dev>
References: <596440@nixpkgs.nixlore.dev> <596440.rc4877404502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596440#discussion_r4893264877
X-GitHub-Login: amdlift
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lichii/package.nix b/pkgs/by-name/li/lichii/package.nix
> @@ -0,0 +1,151 @@
> [...]
> +    simpleini
> +    sirit
> +    spirv-headers
> +    tzdb_to_nx
> +    vulkan-headers
> +    vulkan-memory-allocator
> +    vulkan-utility-libraries
> +    xbyak

Oaknut and xbyak now build only on their respective platforms (isAarch and isx86).
