From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qdiskinfo: 0.2 -> 0.3
Date: Mon, 19 Aug 2024 16:36:29 +0000
Message-ID: <335854.rc1722067500@nixpkgs.nixlore.dev>
In-Reply-To: <335854.patch.418bd720f08d@nixpkgs.nixlore.dev>
References: <335854@nixpkgs.nixlore.dev> <335854.patch.418bd720f08d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335854#discussion_r1722067500
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qd/qdiskinfo/package.nix b/pkgs/by-name/qd/qdiskinfo/package.nix
> @@ -9,13 +9,13 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "QDiskInfo";

I think
```suggestion
  pname = "qdiskinfo";
```
is more canonical.
