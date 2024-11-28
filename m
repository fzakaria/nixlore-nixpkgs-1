From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steamvr: init
Date: Thu, 28 Nov 2024 22:09:45 +0000
Message-ID: <341095.rc1862720357@nixpkgs.nixlore.dev>
In-Reply-To: <341095.patch.bf942b579758@nixpkgs.nixlore.dev>
References: <341095@nixpkgs.nixlore.dev> <341095.patch.bf942b579758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341095#discussion_r1862720357
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steamvr/linux.nix b/pkgs/by-name/st/steamvr/linux.nix
> @@ -0,0 +1,148 @@
> [...]
> +      bzip2
> +      expat
> +      gtk2
> +      gdk-pixbuf
> +      glib
> +      glibc
> +      libdrm
> +      libgcc.lib

```suggestion
      (lib.getLib stdenv.cc.cc)
```
