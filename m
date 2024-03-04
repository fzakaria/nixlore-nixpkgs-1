From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] certmonger: init at 0.79.19
Date: Mon, 04 Mar 2024 21:58:51 +0000
Message-ID: <290729.rc1511850643@nixpkgs.nixlore.dev>
In-Reply-To: <290729.rc1501208290@nixpkgs.nixlore.dev>
References: <290729@nixpkgs.nixlore.dev> <290729.rc1501208290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290729#discussion_r1511850643
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/certmonger/package.nix b/pkgs/by-name/ce/certmonger/package.nix
> @@ -0,0 +1,151 @@
> [...]
> +    "--with-tmpdir=${runtimeDir}"
> +    "--with-file-store-dir=${storeDir}"
> +    "--with-xmlrpc"
> +    "--enable-systemd"
> +    "--enable-tmpfiles"
> +    "--disable-dsa"
> +    "--enable-pie"
> +    "--enable-now"

done
