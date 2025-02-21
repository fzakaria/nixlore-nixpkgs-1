From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freebsd.{jail,jls,jexec}: init
Date: Fri, 21 Feb 2025 22:42:34 +0000
Message-ID: <384017.rc1966287992@nixpkgs.nixlore.dev>
In-Reply-To: <384017.patch.2ba010e7f0fe@nixpkgs.nixlore.dev>
References: <384017@nixpkgs.nixlore.dev> <384017.patch.2ba010e7f0fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384017#discussion_r1966287992
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/jail-use-path.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/jail-use-path.patch
> @@ -0,0 +1,112 @@
> +In a NixOS-like system, it doesn't make sense to hardcode these absolute paths.
> +They even already use execvp!
> +

Thanks :)
