From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tone: 0.1.5 -> 0.2.3
Date: Fri, 13 Dec 2024 19:16:37 +0000
Message-ID: <364325.rc1884378958@nixpkgs.nixlore.dev>
In-Reply-To: <364325.patch.152ca0510ef9@nixpkgs.nixlore.dev>
References: <364325@nixpkgs.nixlore.dev> <364325.patch.152ca0510ef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364325#discussion_r1884378958
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tone/package.nix b/pkgs/by-name/to/tone/package.nix
> @@ -22,12 +29,18 @@ buildDotnetModule rec {
> [...]
>      homepage = "https://github.com/sandreas/tone";
>      description = "Cross platform utility to dump and modify audio metadata for a wide variety of formats";
> -    license = licenses.asl20;
> -    maintainers = [ maintainers.jvanbruegge ];
> -    platforms = platforms.linux;
> +    changelog = "https://github.com/sandreas/tone/releases/tag/v${version}";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib; [ maintainers.jvanbruegge ];

```suggestion
    maintainers = with lib.maintainers; [ jvanbruegge ];
```
