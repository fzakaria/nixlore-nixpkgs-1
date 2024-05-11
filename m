From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: mark packages using librusty_v8 as binaryNativeCode
Date: Sat, 11 May 2024 13:47:39 +0000
Message-ID: <308949.rc1597451539@nixpkgs.nixlore.dev>
In-Reply-To: <308949.rc1597449876@nixpkgs.nixlore.dev>
References: <308949@nixpkgs.nixlore.dev> <308949.rc1597449876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308949#discussion_r1597451539
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/deno/librusty_v8.nix b/pkgs/development/web/deno/librusty_v8.nix
> @@ -1,12 +1,15 @@
>  # auto-generated file -- DO NOT EDIT!

`pkgs/development/web/deno/update/librusty_v8.ts`; also updated here.
