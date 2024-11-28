From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lla: init at 0.2.9
Date: Thu, 28 Nov 2024 11:54:36 +0000
Message-ID: <359293.rc1862046071@nixpkgs.nixlore.dev>
In-Reply-To: <359293.patch.6d53ec21a026@nixpkgs.nixlore.dev>
References: <359293@nixpkgs.nixlore.dev> <359293.patch.6d53ec21a026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359293#discussion_r1862046071
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/lla/package.nix b/pkgs/by-name/ll/lla/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  meta = {
> +    description = "Modern alternative to ls";
> +    longDescription = ''
> +      `lla` is a high-performance, extensible alternative to the traditional ls command, written in Rust.
> +      It offers enhanced functionality, customizable output, and a plugin system for extended capabilities.
> +    '';
> +    homepage = "https://github.com/triyanox/lla";
> +    changelog = "https://github.com/triyanox/lla/blob/refs/tags/${version}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/triyanox/lla/blob/refs/tags/v${version}/CHANGELOG.md";
```
