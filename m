From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: pull upstream flake changes
Date: Sun, 18 Feb 2024 20:56:51 +0000
Message-ID: <289513.rc1493842801@nixpkgs.nixlore.dev>
In-Reply-To: <289513.patch.03173009d5d5@nixpkgs.nixlore.dev>
References: <289513@nixpkgs.nixlore.dev> <289513.patch.03173009d5d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289513#discussion_r1493842801
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix

`meta.broken` needs to be adapted to consider Vulkan. Right now the package is broken if only `vulkanSupport` is enabled. 

Right now `vulkanSupport` is also still broken on ARM Mac, and maybe we can get Intel Macs working by enabling `vulkanSupport` for them. See: https://github.com/NixOS/nixpkgs/pull/287554#issuecomment-1946505050
