From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stl-thumb: init at 0.5.0
Date: Sat, 04 Jan 2025 21:41:29 +0000
Message-ID: <370942.rc1903157044@nixpkgs.nixlore.dev>
In-Reply-To: <370942.patch.257eef70a245@nixpkgs.nixlore.dev>
References: <370942@nixpkgs.nixlore.dev> <370942.patch.257eef70a245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370942#discussion_r1903157044
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stl-thumb/package.nix b/pkgs/by-name/st/stl-thumb/package.nix
> @@ -0,0 +1,62 @@
> +{
> +  lib,
> +  pkgs,

```suggestion
```
We don't call `pkgs` inside Nixpkgs.
