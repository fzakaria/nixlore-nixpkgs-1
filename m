From: "judgeNotFound" <judgeNotFound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vegastrike: init at 0.8.0
Date: Fri, 26 Jul 2024 13:30:27 +0000
Message-ID: <285802.rc1693066207@nixpkgs.nixlore.dev>
In-Reply-To: <285802.patch.b055dbb09887@nixpkgs.nixlore.dev>
References: <285802@nixpkgs.nixlore.dev> <285802.patch.b055dbb09887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285802#discussion_r1693066207
X-GitHub-Login: judgeNotFound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vegastrike-utcs-data/package.nix b/pkgs/by-name/ve/vegastrike-utcs-data/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +, stdenv
> +, fetchFromGitHub
> +, vegastrike
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "vegastrike-utcs-data";
> +  inherit (vegastrike) version;

```suggestion
  version = "0.8.0";
```
