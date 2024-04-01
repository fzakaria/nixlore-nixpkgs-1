From: "Assistant" <Assistant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flye: init at 2.9.3
Date: Mon, 01 Apr 2024 07:50:51 +0000
Message-ID: <299431.rc1546064651@nixpkgs.nixlore.dev>
In-Reply-To: <299431.rc1544867944@nixpkgs.nixlore.dev>
References: <299431@nixpkgs.nixlore.dev> <299431.rc1544867944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299431#discussion_r1546064651
X-GitHub-Login: Assistant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flye/package.nix b/pkgs/by-name/fl/flye/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  buildInputs = [
> +    zlib
> +    curl
> +    libdeflate
> +  ];
> +
> +  patches = [ ./aarch64-fix.patch ];

I will mark this as resolved. I left it open while I considered the change, but I've concluded that patching the source indiscriminately seems better to me, as it is more consistent with how it handles `aarch64-darwin` and mirrors the fix I've proposed to upstream.

Unless I misunderstood your messages you appear to not prefer one way over the other which tells me one is not more idiomatic than the other. If that is the case please let me know, as that would affect my decision.
