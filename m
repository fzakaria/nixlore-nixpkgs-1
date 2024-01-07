From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibtool: init
Date: Sun, 07 Jan 2024 21:09:28 +0000
Message-ID: <279450.rc1444073167@nixpkgs.nixlore.dev>
In-Reply-To: <279450@nixpkgs.nixlore.dev>
References: <279450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279450#discussion_r1444073167
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/libtool/glibtool.nix b/pkgs/development/tools/misc/libtool/glibtool.nix
> @@ -0,0 +1,7 @@
> +{ libtool, ... }:
> +
> +libtool.overrideAttrs (finalAttrs: prevAttrs: {
> +  pname = "g" + prevAttrs.pname;
> +  meta.mainProgram = "g" + prevAttrs.pname;

```suggestion
  pname = "glibtool";
  meta.mainProgram = "glibtool";
```

#277994
