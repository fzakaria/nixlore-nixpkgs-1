From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] juce: 8.0.4 -> 8.0.6
Date: Thu, 30 Jan 2025 08:34:54 +0000
Message-ID: <377915.rc1935207224@nixpkgs.nixlore.dev>
In-Reply-To: <377915.patch.acbf220e6f65@nixpkgs.nixlore.dev>
References: <377915@nixpkgs.nixlore.dev> <377915.patch.acbf220e6f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377915#discussion_r1935207224
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/juce/default.nix b/pkgs/development/misc/juce/default.nix
> @@ -28,17 +28,18 @@
> [...]
> +  version = "8.0.6";
>  
>    src = fetchFromGitHub {
>      owner = "juce-framework";
>      repo = "juce";
> -    rev = finalAttrs.version;
> -    hash = "sha256-iAueT+yHwUUHOzqfK5zXEZQ0GgOKJ9q9TyRrVfWdewc=";
> +    tag = "${finalAttrs.version}";

```suggestion
    tag = finalAttrs.version;
```
