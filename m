From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bootdev-cli: init at 1.19.0
Date: Thu, 24 Apr 2025 17:11:48 +0000
Message-ID: <401340.rc2058894819@nixpkgs.nixlore.dev>
In-Reply-To: <401340.patch.26a949d2699e@nixpkgs.nixlore.dev>
References: <401340@nixpkgs.nixlore.dev> <401340.patch.26a949d2699e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401340#discussion_r2058894819
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bootdev-cli/package.nix b/pkgs/by-name/bo/bootdev-cli/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +      --bash <($out/bin/bootdev completion bash) \
> +      --zsh <($out/bin/bootdev completion zsh) \
> +      --fish <($out/bin/bootdev completion fish)
> +  '';
> +
> +  meta = {
> +    description = "CLI used to complete coding challenges and lessons on Boot.dev";
> +    homepage = "https://github.com/bootdotdev/bootdev";

```suggestion
    homepage = "https://github.com/bootdotdev/bootdev";
    changelog = "https://github.com/bootdotdev/bootdev/releases/tag/v${version}";
```
