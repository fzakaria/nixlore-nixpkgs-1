From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] video2x: init at 6.4.0
Date: Mon, 24 Feb 2025 03:53:47 +0000
Message-ID: <384665.rc1967015568@nixpkgs.nixlore.dev>
In-Reply-To: <384665.patch.d72a965501d4@nixpkgs.nixlore.dev>
References: <384665@nixpkgs.nixlore.dev> <384665.patch.d72a965501d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384665#discussion_r1967015568
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/video2x/package.nix b/pkgs/by-name/vi/video2x/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +in
> +appimageTools.wrapType2 {
> +  inherit pname version src;
> +
> +  meta = with lib; {
> +    description = "AI-powered video upscaling tool";

```suggestion
    description = "AI-powered video upscaling tool";
    changelog = "https://github.com/k4yt3x/video2x/releases/tag/${version}/CHANGELOG.md";
```
