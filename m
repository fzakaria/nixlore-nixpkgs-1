From: "asmir-abdulahovic" <asmir-abdulahovic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stm32cubemx: Can't initiate JxBrowser engine
Date: Tue, 09 Jan 2024 21:11:08 +0000
Message-ID: <272342.c1883798366@nixpkgs.nixlore.dev>
In-Reply-To: <272342@nixpkgs.nixlore.dev>
References: <272342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272342#issuecomment-1883798366
X-GitHub-Login: asmir-abdulahovic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've kinda got it to work using FHS env.

Only issue I have is that the CubeMX now requires login for code generation, and the login window (embedded browser) takes a while to appear on Wayland (Sway) and uses a lot of the CPU for no reason, while it appears OK on X11. 
Though you only need to login once, and than it works normaly.

I have updated package here :
https://git.project-cloud.net/asmir/nixos_flake_config/src/branch/master/packages/stm32cubemx/default.nix

I guess I shold make a pull request out of it.
