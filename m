From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckstation: unstable-2023-09-30 -> unstable-2023-12-04
Date: Thu, 21 Dec 2023 18:22:01 +0000
Message-ID: <273855.rc1434379967@nixpkgs.nixlore.dev>
In-Reply-To: <273855.patch.68004a3c9d2c@nixpkgs.nixlore.dev>
References: <273855@nixpkgs.nixlore.dev> <273855.patch.68004a3c9d2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273855#discussion_r1434379967
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/duckstation/default.nix b/pkgs/applications/emulators/duckstation/default.nix
> @@ -41,9 +41,9 @@ stdenv.mkDerivation (finalAttrs: {
>      (substituteAll {
>        src = ./002-hardcode-vars.diff;
>        gitHash = finalAttrs.src.rev;
> -      gitBranch = "master";
> -      gitTag = "0.1-5889-gd5608bf1";
> -      gitDate = "2023-09-30T23:20:09+10:00";
> +      gitBranch = "HEAD";

```suggestion
      gitBranch = "master";
```
