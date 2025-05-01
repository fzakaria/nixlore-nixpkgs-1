From: "PhiliPdB" <PhiliPdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] technitium-dns-server: 13.2 -> 13.6
Date: Thu, 01 May 2025 20:07:00 +0000
Message-ID: <403387.rc2070737860@nixpkgs.nixlore.dev>
In-Reply-To: <403387.patch.4d08a051889f@nixpkgs.nixlore.dev>
References: <403387@nixpkgs.nixlore.dev> <403387.patch.4d08a051889f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403387#discussion_r2070737860
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/technitium-dns-server/package.nix b/pkgs/by-name/te/technitium-dns-server/package.nix
> @@ -9,13 +9,13 @@
>  }:
>  buildDotnetModule rec {
>    pname = "technitium-dns-server";
> -  version = "13.2";
> +  version = "13.6";

```suggestion
  version = "13.6.0";
```
Because that seems to be the correct tag to use.
