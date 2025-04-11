From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] g-ls: init at 0.30.0
Date: Fri, 11 Apr 2025 13:33:30 +0000
Message-ID: <364505.rc2039576027@nixpkgs.nixlore.dev>
In-Reply-To: <364505.patch.4e324117dd3f@nixpkgs.nixlore.dev>
References: <364505@nixpkgs.nixlore.dev> <364505.patch.4e324117dd3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364505#discussion_r2039576027
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/g-/g-ls/package.nix b/pkgs/by-name/g-/g-ls/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +      --fish completions/fish/g.fish
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Powerful ls alternative written in Go";
> +    homepage = "https://github.com/Equationzhao/g";

```suggestion
    homepage = "https://github.com/Equationzhao/g";
    changelog = "https://github.com/Equationzhao/g/releases/tag/${src.tag}";
```
