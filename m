From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-mod-upgrade: init at 0.11.0
Date: Fri, 21 Feb 2025 15:07:48 +0000
Message-ID: <383895.rc1965650244@nixpkgs.nixlore.dev>
In-Reply-To: <383895.patch.6dc8946ea719@nixpkgs.nixlore.dev>
References: <383895@nixpkgs.nixlore.dev> <383895.patch.6dc8946ea719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383895#discussion_r1965650244
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-mod-upgrade/package.nix b/pkgs/by-name/go/go-mod-upgrade/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-RjP9Yt3jzLcgkPKFboMnOZw0qRJQzSRstQtadj8bzlI=";
> +  };
> +
> +  vendorHash = "sha256-Qx+8DfeZyNSTf5k4juX7+0IXT4zY2LJMuMw3e1HrxBs=";
> +
> +  meta = {
> +    description = "Update outdated Go dependencies interactively";

```suggestion
    description = "Update outdated Go dependencies interactively";
    changelog = "https://github.com/oligot/go-mod-upgrade/releases/tag/v${version}/CHANGELOG.md";
```
