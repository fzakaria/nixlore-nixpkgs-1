From: "TudbuT" <TudbuT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recaf-launcher: init at 0.8.1
Date: Sat, 22 Feb 2025 00:04:50 +0000
Message-ID: <384026.rc1966337083@nixpkgs.nixlore.dev>
In-Reply-To: <384026.rc1966244054@nixpkgs.nixlore.dev>
References: <384026@nixpkgs.nixlore.dev> <384026.rc1966244054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384026#discussion_r1966337083
X-GitHub-Login: TudbuT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/recaf-launcher/package.nix b/pkgs/by-name/re/recaf-launcher/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +      xorg_sys_opengl.out
> +    ];
> +
> +  runScript = "java -jar ${jar}";
> +
> +  meta = {
> +    description = "Simple launcher for Recaf 4.X and above - a modern Java bytecode editor";
> +    homepage = "https://recaf.coley.software";

Done, thank you!
