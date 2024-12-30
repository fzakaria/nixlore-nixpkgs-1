From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-memory-allocator: use tag in src, do not reference src
Date: Mon, 30 Dec 2024 01:42:57 +0000
Message-ID: <368245.rc1899234890@nixpkgs.nixlore.dev>
In-Reply-To: <368245.rc1897620520@nixpkgs.nixlore.dev>
References: <368245@nixpkgs.nixlore.dev> <368245.rc1897620520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368245#discussion_r1899234890
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vu/vulkan-memory-allocator/package.nix b/pkgs/by-name/vu/vulkan-memory-allocator/package.nix
> @@ -4,6 +4,7 @@
>    fetchFromGitHub,
>    fetchpatch,
>    cmake,
> +  gitUpdater,

ok then
