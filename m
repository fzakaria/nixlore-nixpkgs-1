From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cavalier: 2023.01.29 -> 2024.1.0, refactor
Date: Fri, 23 Feb 2024 01:13:13 +0000
Message-ID: <285967.rc1500127948@nixpkgs.nixlore.dev>
In-Reply-To: <285967.rc1499911966@nixpkgs.nixlore.dev>
References: <285967@nixpkgs.nixlore.dev> <285967.rc1499911966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285967#discussion_r1500127948
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cavalier/package.nix b/pkgs/by-name/ca/cavalier/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +  buildInputs = [
> +    glib
> +    gtk4
> +    libadwaita
> +  ];
> +
> +  runtimeDeps = [

Yes.

```
---> System.DllNotFoundException: Unable to load shared library 'libgtk-4.so.1' or one of its dependencies. In order to help diagnose loading problems, consider using a tool like strace. If you're using glibc, consider setting the LD_DEBUG environment variable:
/nix/store/4279vhdwfbv3bmk8h9s3zkjfabjf0i9s-cavalier-2024.1.0/lib/cavalier/libgtk-4.so.1: cannot open shared object file: No such file or directory

---> System.DllNotFoundException: Unable to load shared library 'libadwaita-1.so.0' or one of its dependencies. In order to help diagnose loading problems, consider using a tool like strace. If you're using glibc, consider setting the LD_DEBUG environment variable:
/nix/store/dc9jbs7f25fr4a6bf8kg4ch6b2hn9nm8-cavalier-2024.1.0/lib/cavalier/libadwaita-1.so.0: cannot open shared object file: No such file or directory
```
