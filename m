From: "ilarvne" <ilarvne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goshs: init at 1.0.2
Date: Thu, 10 Apr 2025 01:00:33 +0000
Message-ID: <366872.rc2036339155@nixpkgs.nixlore.dev>
In-Reply-To: <366872.patch.8cfac770ffd3@nixpkgs.nixlore.dev>
References: <366872@nixpkgs.nixlore.dev> <366872.patch.8cfac770ffd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366872#discussion_r2036339155
X-GitHub-Login: ilarvne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goshs/package.nix b/pkgs/by-name/go/goshs/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
> +
> +  __darwinAllowLocalNetworking = true;
> +
> +  meta = {
> +    description = "Simple, yet feature-rich web server written in Go";
> +    homepage = "https://goshs.de";
> +    changelog = "https://github.com/patrickhener/goshs/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/patrickhener/goshs/releases/tag/v${finalAttrs.version}";
```
