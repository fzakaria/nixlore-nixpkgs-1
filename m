From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] limine: init at 7.3.0
Date: Mon, 25 Mar 2024 14:56:30 +0000
Message-ID: <298048.rc1537731903@nixpkgs.nixlore.dev>
In-Reply-To: <298048.patch.9dcf51fae3ea@nixpkgs.nixlore.dev>
References: <298048@nixpkgs.nixlore.dev> <298048.patch.9dcf51fae3ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298048#discussion_r1537731903
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  outputs = [ "out" "doc" "dev" "man" ];
> +
> +  meta = with lib; {
> +    homepage = "https://limine-bootloader.org/";
> +    description = "Limine Bootloader";
> +    # Caution. Some submodules have different licenses.
> +    license = licenses.bsd2;

nit: Licenses can be a list, if you need to specify multiple. But it's ok like this as well.
