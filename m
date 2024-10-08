From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] styluslabs-write: init at 2024-10-12
Date: Tue, 08 Oct 2024 05:01:59 +0000
Message-ID: <346463.rc1791195994@nixpkgs.nixlore.dev>
In-Reply-To: <346463.r2353384650@nixpkgs.nixlore.dev>
References: <346463@nixpkgs.nixlore.dev> <346463.r2353384650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346463#discussion_r1791195994
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/styluslabs-write3/package.nix b/pkgs/by-name/st/styluslabs-write3/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +    name = "Write3";
> +    desktopName = "Write3";
> +    comment = "A word processor for handwriting";
> +    mimeTypes = [ "image/svg+xml" ];
> +    exec = "Write3";
> +    icon = "Write3";
> +    categories = [ "Office" ];
> +  };

There's a desktop file in the source: https://github.com/styluslabs/Write/blob/7110e5db87c154d28efd9507be4ab768af7403e0/scribbleres/linux/Write.desktop
