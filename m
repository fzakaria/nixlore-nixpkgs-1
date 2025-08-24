From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fzf-tab-completion: init at 0-unstable-2026-01-31
Date: Sun, 24 Aug 2025 05:18:22 +0000
Message-ID: <403580.rc2296513411@nixpkgs.nixlore.dev>
In-Reply-To: <403580.patch.fe0a474d93fd@nixpkgs.nixlore.dev>
References: <403580@nixpkgs.nixlore.dev> <403580.patch.fe0a474d93fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403580#discussion_r2296513411
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rl/rl_custom_function/package.nix b/pkgs/by-name/rl/rl_custom_function/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  meta = {
> +    description = "Inject custom functions into readline";
> +    homepage = "https://github.com/lincheney/rl_custom_function";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = [ lib.maintainers.bmrips ];
> +    platforms = lib.platforms.all;
> +    badPlatforms = [ "lib.systems.inspect.platformPatterns.isAarch" ];

I don't see isAarch
```
nix-repl> lib.systems.inspect.platformPatterns
{
  isStatic = { ... };
}
```

there are `lib.platforms.aarch` and `lib.platforms.aarch64`
