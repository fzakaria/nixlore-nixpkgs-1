From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] simpleBluez: init at 0.7.3, simpleDBus: init at 0.7.3, zmkBATx: init at 1.0.1
Date: Thu, 30 May 2024 13:52:51 +0000
Message-ID: <315844.rc1620766029@nixpkgs.nixlore.dev>
In-Reply-To: <315844.rc1620561915@nixpkgs.nixlore.dev>
References: <315844@nixpkgs.nixlore.dev> <315844.rc1620561915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315844#discussion_r1620766029
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simpleBluez/package.nix b/pkgs/by-name/si/simpleBluez/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    "out"
> +    "dev"
> +  ];
> +
> +  sourceRoot = "${src.name}/simplebluez";
> +
> +  cmakeFlags = [
> +    "-DLIBFMT_LOCAL_PATH=${fmt_9.src}"

It says
```
simpleBluez> CMake Error at CMakeLists.txt:19 (set_target_properties):
simpleBluez>   set_target_properties Can not find target to add properties to: fmt
```
