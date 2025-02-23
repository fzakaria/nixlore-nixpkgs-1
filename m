From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flottbot: 0.14.0 -> 0.15.0
Date: Sun, 23 Feb 2025 01:48:27 +0000
Message-ID: <384377.rc1966647771@nixpkgs.nixlore.dev>
In-Reply-To: <384377.patch.fb69f730b410@nixpkgs.nixlore.dev>
References: <384377@nixpkgs.nixlore.dev> <384377.patch.fb69f730b410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384377#discussion_r1966647771
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flottbot/package.nix b/pkgs/by-name/fl/flottbot/package.nix
> @@ -7,13 +7,13 @@
> [...]
>    pname = "flottbot";
> -  version = "0.14.0";
> +  version = "0.15.0";
>  
>    src = fetchFromGitHub {
>      owner = "target";
>      repo = "flottbot";
>      rev = version;

```suggestion
    tag = version;
```
