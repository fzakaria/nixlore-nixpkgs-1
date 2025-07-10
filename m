From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regina-normal: init at 7.4.1
Date: Thu, 10 Jul 2025 04:59:55 +0000
Message-ID: <423945.rc2196571922@nixpkgs.nixlore.dev>
In-Reply-To: <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
References: <423945@nixpkgs.nixlore.dev> <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423945#discussion_r2196571922
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regina-normal/package.nix b/pkgs/by-name/re/regina-normal/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +  pname = "regina-normal";
> +  version = "7.3-unstable-2025-07-09";
> +
> +  src = fetchFromGitHub {
> +    owner = "regina-normal";
> +    repo = "regina";
> +    rev = "29d0894158187eed49833550fa73f9a214d66463";
> +    sha256 = "sha256-L/A4Go+Mr2pHGAQgFRZGgCO0YrN6WuYqET002GdrhCk=";

```suggestion
    hash = "sha256-L/A4Go+Mr2pHGAQgFRZGgCO0YrN6WuYqET002GdrhCk=";
```
