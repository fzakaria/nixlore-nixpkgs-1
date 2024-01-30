From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/no-x-libs: build pipewire without vulkan support
Date: Tue, 30 Jan 2024 09:56:24 +0000
Message-ID: <284738.c1916470112@nixpkgs.nixlore.dev>
In-Reply-To: <284738@nixpkgs.nixlore.dev>
References: <284738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284738#issuecomment-1916470112
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vulkan-loader draws in x11 through https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/vulkan-loader/default.nix#L19 , so 👍🏼 from me
