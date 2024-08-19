From: "RoyDubnium" <RoyDubnium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qdiskinfo: 0.2 -> 0.3
Date: Mon, 19 Aug 2024 16:43:01 +0000
Message-ID: <335854.rc1722074552@nixpkgs.nixlore.dev>
In-Reply-To: <335854.rc1722067500@nixpkgs.nixlore.dev>
References: <335854@nixpkgs.nixlore.dev> <335854.rc1722067500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335854#discussion_r1722074552
X-GitHub-Login: RoyDubnium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qd/qdiskinfo/package.nix b/pkgs/by-name/qd/qdiskinfo/package.nix
> @@ -9,13 +9,13 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "QDiskInfo";

Agreed, the name should be lowercase. I believe I wrote it like that so it would match the executable name, but the lowercase name is definitely more fitting with nixpkgs.
