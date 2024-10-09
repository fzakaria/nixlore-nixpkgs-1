From: "lukts30" <lukts30@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] styluslabs-write: init at 2024-10-12
Date: Wed, 09 Oct 2024 14:14:16 +0000
Message-ID: <346463.rc1793610228@nixpkgs.nixlore.dev>
In-Reply-To: <346463.rc1792482916@nixpkgs.nixlore.dev>
References: <346463@nixpkgs.nixlore.dev> <346463.rc1792482916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346463#discussion_r1793610228
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/styluslabs-write/package.nix b/pkgs/by-name/st/styluslabs-write/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +    owner = "styluslabs";
> +    repo = "Write";
> +    rev = "7110e5db87c154d28efd9507be4ab768af7403e0";
> +    hash = "sha256-/IYI/trC14IBYtYn9LkjNrMZoCn6jtQIgq0ZqnsLISs=";
> +    fetchSubmodules = true;
> +  };
> +
> +  patches = [ ./sdl2_link_dynamic.patch ];

https://github.com/styluslabs/Write/pull/3
