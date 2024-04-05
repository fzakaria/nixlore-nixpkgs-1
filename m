From: "Mintsuki" <Mintsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] limine: init at 7.3.0
Date: Fri, 05 Apr 2024 14:34:22 +0000
Message-ID: <298048.rc1553766419@nixpkgs.nixlore.dev>
In-Reply-To: <298048.rc1553621609@nixpkgs.nixlore.dev>
References: <298048@nixpkgs.nixlore.dev> <298048.rc1553621609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298048#discussion_r1553766419
X-GitHub-Login: Mintsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  outputs = [ "out" "doc" "dev" "man" ];
> +
> +  meta = with lib; {
> +    homepage = "https://limine-bootloader.org/";
> +    description = "Limine Bootloader and Tools";
> +    # Caution. Some submodules have different licenses.
> +    license = licenses.bsd2;

Well, we didn't really say that, we are not lawyers... If it's better to be explicit and list the licenses of all submodules so be it. I guess it would be worth looking for similar precedents in nixpkgs to see if all submodule licenses get exposed or not.
