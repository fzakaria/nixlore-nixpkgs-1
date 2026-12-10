From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lichii: init at 457
Date: Thu, 10 Dec 2026 18:45:59 +0000
Message-ID: <596440.rc4877404502@nixpkgs.nixlore.dev>
In-Reply-To: <596440.patch.d2554b8b03e3@nixpkgs.nixlore.dev>
References: <596440@nixpkgs.nixlore.dev> <596440.patch.d2554b8b03e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596440#discussion_r4877404502
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210184559.ki6LlkMGYwir7I3RCtR0t92Vu5xLeKzfTumIC2QsggE@z>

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

`xbyak` is only necessary for x86 platforms, you can hide it behind `lib.optionals stdenv.hostPlatform.isx86_64` similarly to `oaknut`
