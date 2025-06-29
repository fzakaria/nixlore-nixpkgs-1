From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrpp: 1.1.0 -> 1.2.1
Date: Sun, 29 Jun 2025 09:14:30 +0000
Message-ID: <420930.rc2173667301@nixpkgs.nixlore.dev>
In-Reply-To: <420930.patch.8945102f1322@nixpkgs.nixlore.dev>
References: <420930@nixpkgs.nixlore.dev> <420930.patch.8945102f1322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420930#discussion_r2173667301
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdrpp/package.nix b/pkgs/by-name/sd/sdrpp/package.nix
> @@ -69,9 +69,10 @@ stdenv.mkDerivation rec {
>    # SDR++ uses a rolling release model.
>    # Choose a git hash from head and use the date from that commit as
>    # version qualifier
> -  git_hash = "27ab5bf3c194169ddf60ca312723fce96149cc8e";
> -  git_date = "2024-01-22";
> -  version = "1.1.0-unstable-" + git_date;
> +  git_hash = "a94e2d6712a6e5c80d6f6f27052e38be8a2ae0a9";
> +  git_date = "2024-06-25";

```suggestion
  git_date = "2025-06-25";
```
