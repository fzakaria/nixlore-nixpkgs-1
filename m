From: "fsagbuya" <fsagbuya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkbootimage: init at 2.3-unstable-2022-05-26
Date: Sun, 03 Dec 2023 14:50:05 +0000
Message-ID: <270950.rc1413121809@nixpkgs.nixlore.dev>
In-Reply-To: <270950.rc1412839130@nixpkgs.nixlore.dev>
References: <270950@nixpkgs.nixlore.dev> <270950.rc1412839130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270950#discussion_r1413121809
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mk/mkbootimage/package.nix b/pkgs/by-name/mk/mkbootimage/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    description = "An open source replacement of the Xilinx bootgen application";
> +    homepage = "https://github.com/antmicro/zynq-mkbootimage";
> +    license = licenses.bsd2;
> +    platforms = platforms.linux;
> +    maintainers = [ maintainers.fsagbuya ];
> +    mainProgram = "mkbootimage";
> +  };
> +}

May I know the significance of the requested change?
