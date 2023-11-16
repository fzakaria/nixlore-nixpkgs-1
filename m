From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] framework-tool: init at unstable-2023-11-14
Date: Thu, 16 Nov 2023 13:52:25 +0000
Message-ID: <267578.rc1395726355@nixpkgs.nixlore.dev>
In-Reply-To: <267578.rc1394310385@nixpkgs.nixlore.dev>
References: <267578@nixpkgs.nixlore.dev> <267578.rc1394310385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267578#discussion_r1395726355
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/framework-tool/package.nix b/pkgs/by-name/fr/framework-tool/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  buildInputs = [ udev ];
> +
> +  meta = with lib; {
> +    description = "Swiss army knife for Framework laptops";
> +    homepage = "https://github.com/FrameworkComputer/framework-system";
> +    license = licenses.bsd3;
> +    platforms = platforms.linux;
> +    mainProgram = "framework_tool";

Well actually there must be a maintainer for new packages: https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes, feel free to add me to it.

`maintainers = with maintainers; [ nickcao ];`
