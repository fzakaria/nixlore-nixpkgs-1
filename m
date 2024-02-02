From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpt4all-chat: init at 2.6.2
Date: Fri, 02 Feb 2024 13:31:27 +0000
Message-ID: <285719.rc1476064579@nixpkgs.nixlore.dev>
In-Reply-To: <285719.rc1476030733@nixpkgs.nixlore.dev>
References: <285719@nixpkgs.nixlore.dev> <285719.rc1476030733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285719#discussion_r1476064579
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpt4all-chat/package.nix b/pkgs/by-name/gp/gpt4all-chat/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    qt6.qt5compat
> +    shaderc
> +    vulkan-headers
> +    wayland
> +  ];
> +
> +  cmakeFlags = [
> +    "-DGPT4ALL_AVX_ONLY=ON"

Fixed! Thanks!
