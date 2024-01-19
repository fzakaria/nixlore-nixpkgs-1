From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bsync: init at 20231221-25f7773
Date: Fri, 19 Jan 2024 08:27:37 +0000
Message-ID: <281814.rc1458567567@nixpkgs.nixlore.dev>
In-Reply-To: <281814.patch.81d9d36ea917@nixpkgs.nixlore.dev>
References: <281814@nixpkgs.nixlore.dev> <281814.patch.81d9d36ea917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281814#discussion_r1458567567
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bs/bsync/package.nix b/pkgs/by-name/bs/bsync/package.nix
> @@ -0,0 +1,31 @@
> +{ lib
> +, fetchFromGitHub
> +, stdenv
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "bsync";
> +  version = "20231221-25f7773";

I think unstable versions are usually done in this format. You'll have to redo the commit message as well

```suggestion
  version = "unstable-2023-12-21";
```
