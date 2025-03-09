From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-du: 1.2.1 -> 1.2.2
Date: Sun, 09 Mar 2025 15:22:48 +0000
Message-ID: <384318.rc1986349067@nixpkgs.nixlore.dev>
In-Reply-To: <384318.rc1986079644@nixpkgs.nixlore.dev>
References: <384318@nixpkgs.nixlore.dev> <384318.rc1986079644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384318#discussion_r1986349067
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-du/default.nix b/pkgs/tools/package-management/nix-du/default.nix
> @@ -13,17 +13,17 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "symphorien";
>      repo = "nix-du";
> -    rev = "v${version}";
> -    sha256 = "sha256-WImnfkBU17SFQG1DzVUdsNq3hkiISNjAVZr2xGbgwHg=";
> +    tag = "v${version}";
> +    sha256 = "sha256-RkGPXjog2XR3ISlWMQZ1rzy3SwE5IPAKP09FIZ6LwkM=";

done
