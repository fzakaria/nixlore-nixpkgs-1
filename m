From: "wladmis" <wladmis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pam_mktemp: init at 1.1.1
Date: Sat, 28 Oct 2023 14:23:03 +0000
Message-ID: <263047.rc1375261604@nixpkgs.nixlore.dev>
In-Reply-To: <263047.rc1375259275@nixpkgs.nixlore.dev>
References: <263047@nixpkgs.nixlore.dev> <263047.rc1375259275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263047#discussion_r1375261604
X-GitHub-Login: wladmis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pam_mktemp/default.nix b/pkgs/os-specific/linux/pam_mktemp/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  buildInputs = [ pam e2fsprogs ];
> +
> +  makeFlags = [ "DESTDIR=$(out)" ];
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with lib; {
> +    homepage = "https://openwall.co/pam/";

Oops! Will fix it.
