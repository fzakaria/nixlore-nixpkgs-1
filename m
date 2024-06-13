From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The `rerun` binary from `rerun-sdk` fail to start the standalone viewer and the web viewer
Date: Thu, 13 Jun 2024 23:22:19 +0000
Message-ID: <319165.c2166944419@nixpkgs.nixlore.dev>
In-Reply-To: <319165@nixpkgs.nixlore.dev>
References: <319165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319165#issuecomment-2166944419
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The --web-viewer is disabled because that's how maturin built the project. You need to figure out how to pass the extra --feature options through to make it work.

I see, I can try to figure that out.

> The standalone app must be breaking because of something like X/Wayland/GL/Vulkan. The standalone app works fine for me on wayland with intel integrated graphics. Why don't you start by describing your set-up and by running LD_DEBUG=libs rerun (no --web-viewer)

I tried `LD_DEBUG=libs` but it does not provide more information. The only useful message so far is about `Winit`. What confuses me is that `pkgs.rerun` works fine.
