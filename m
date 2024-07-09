From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surfer: init at v0.2.0
Date: Tue, 09 Jul 2024 08:25:16 +0000
Message-ID: <324637.rc1669987469@nixpkgs.nixlore.dev>
In-Reply-To: <324637.rc1667496082@nixpkgs.nixlore.dev>
References: <324637@nixpkgs.nixlore.dev> <324637.rc1667496082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324637#discussion_r1669987469
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surfer/package.nix b/pkgs/by-name/su/surfer/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    stdenv.cc.cc.libgcc
> +  ];
> +
> +  runtimeDependencies = [
> +    openssl
> +    wayland
> +    libxkbcommon
> +    libGL

@getchoo What can I do to resolve this conversation? I have added a comment explaining the dlopen situation. Should I also try to remove pkg-config dependency? I am not familiar with details of linking/finding libs on nix so a more direct request would be helpful.
