From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crusader: init at 0.3.2
Date: Mon, 20 Jan 2025 09:31:16 +0000
Message-ID: <374879.rc1922073872@nixpkgs.nixlore.dev>
In-Reply-To: <374879.rc1922051884@nixpkgs.nixlore.dev>
References: <374879@nixpkgs.nixlore.dev> <374879.rc1922051884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374879#discussion_r1922073872
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crusader/package.nix b/pkgs/by-name/cr/crusader/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  meta = {
> +    description = "Network throughput and latency tester";
> +    homepage = "https://github.com/Zoxc/crusader";
> +    changelog = "https://github.com/Zoxc/crusader/blob/v${version}/CHANGELOG.md";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ x123 ];
> +    platforms = lib.platforms.all;
> +  };

Probably, yes. I've set the CLI binary as the mainProgram.
