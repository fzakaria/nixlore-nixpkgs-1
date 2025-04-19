From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jd-diff-patch: modernize and update
Date: Sat, 19 Apr 2025 13:04:27 +0000
Message-ID: <396797.rc2051472265@nixpkgs.nixlore.dev>
In-Reply-To: <396797.patch.dd2880a5b2b0@nixpkgs.nixlore.dev>
References: <396797@nixpkgs.nixlore.dev> <396797.patch.dd2880a5b2b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396797#discussion_r2051472265
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jd/jd-diff-patch/package.nix b/pkgs/by-name/jd/jd-diff-patch/package.nix
> @@ -4,32 +4,35 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "josephburnett";
>      repo = "jd";
> -    rev = "v${version}";
> -    sha256 = "sha256-chCxbbRZEE29KVnTQWID889kJ2H4qJGVL+vsxzr6VtA=";
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "sha256-sA3NzCl9dR6cZnZNFa7Sqb1KUPSWA1h8ReZqR+SRjgk";

```suggestion
    hash = "sha256-sA3NzCl9dR6cZnZNFa7Sqb1KUPSWA1h8ReZqR+SRjgk";
```
