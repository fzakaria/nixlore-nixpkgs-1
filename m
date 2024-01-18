From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bsync: init at 20231221-25f7773
Date: Thu, 18 Jan 2024 23:14:20 +0000
Message-ID: <281814.rc1458072698@nixpkgs.nixlore.dev>
In-Reply-To: <281814@nixpkgs.nixlore.dev>
References: <281814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281814#discussion_r1458072698
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/bsync/default.nix b/pkgs/applications/networking/sync/bsync/default.nix
> @@ -0,0 +1,31 @@
> +{ lib
> +, fetchFromGitHub
> +, stdenv
> +}:
> +
> +stdenv.mkDerivation rec {

I don't think the `rec` is necessary here

```suggestion
stdenv.mkDerivation {
```
