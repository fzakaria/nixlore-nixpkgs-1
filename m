From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dformat: init at 0.15.2
Date: Thu, 24 Apr 2025 17:07:41 +0000
Message-ID: <401429.rc2058888992@nixpkgs.nixlore.dev>
In-Reply-To: <401429.patch.fc81f11cc158@nixpkgs.nixlore.dev>
References: <401429@nixpkgs.nixlore.dev> <401429.patch.fc81f11cc158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401429#discussion_r2058888992
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/df/dformat/package.nix b/pkgs/by-name/df/dformat/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    runHook preInstall
> +    install -Dm755 bin/dfmt -t $out/bin
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Formatter for D source code";
> +    homepage = "https://github.com/dlang-community/dfmt";

```suggestion
    homepage = "https://github.com/dlang-community/dfmt";
    changelog = "https://github.com/dlang-community/dfmt/releases/tag/v${version}";
```
