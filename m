From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-memory-allocator: use tag in src, do not reference src
Date: Thu, 26 Dec 2024 04:42:02 +0000
Message-ID: <368245.rc1897620520@nixpkgs.nixlore.dev>
In-Reply-To: <368245.patch.5c7843fd17d4@nixpkgs.nixlore.dev>
References: <368245@nixpkgs.nixlore.dev> <368245.patch.5c7843fd17d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368245#discussion_r1897620520
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vu/vulkan-memory-allocator/package.nix b/pkgs/by-name/vu/vulkan-memory-allocator/package.nix
> @@ -4,6 +4,7 @@
>    fetchFromGitHub,
>    fetchpatch,
>    cmake,
> +  gitUpdater,

this is probably unnecessary. nix-update will handle git releases fine (if they are just tags and not releases that's different): https://github.com/GPUOpen-LibrariesAndSDKs/VulkanMemoryAllocator/releases

there's no entry here: https://nixpkgs-update-logs.nix-community.org but that might just be that the last update was in may and the package was added in June so there's been nothing to do.
