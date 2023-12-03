From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkbootimage: init at 2.3-unstable-2022-05-26
Date: Sun, 03 Dec 2023 15:00:43 +0000
Message-ID: <270950.rc1413126229@nixpkgs.nixlore.dev>
In-Reply-To: <270950.rc1412839130@nixpkgs.nixlore.dev>
References: <270950@nixpkgs.nixlore.dev> <270950.rc1412839130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270950#discussion_r1413126229
X-GitHub-Login: Janik-Haag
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

this gives the actual git rev (just like the git command you are overwriting) Instead of substituting with some dummy value but to be honest I don't know if it changes much in the output.
