From: "BarrOff" <BarrOff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnss_nis: init at 3.2
Date: Sun, 03 Nov 2024 17:13:36 +0000
Message-ID: <341870.rc1827025562@nixpkgs.nixlore.dev>
In-Reply-To: <341870.rc1822263282@nixpkgs.nixlore.dev>
References: <341870@nixpkgs.nixlore.dev> <341870.rc1822263282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341870#discussion_r1827025562
X-GitHub-Login: BarrOff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnss_nis/package.nix b/pkgs/by-name/li/libnss_nis/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  outputs = [ "out" ];
> +
> +  meta = {
> +    description = "NSS module for glibc, to provide NIS support for glibc.";
> +    changelog = "https://github.com/thkukuk/${pname}/blob/master/NEWS";
> +    homepage = "https://github.com/thkukuk/${pname}";
> +    license = lib.licenses.lgpl21;

Oh, I didn't look that close at the license headers.

I have adjusted the license attribute.
