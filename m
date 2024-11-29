From: "santiagocezar" <santiagocezar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wayland Plasma 6 not working since rebuilding after NVIDIA driver update and flake update, says Xwayland has crashed
Date: Fri, 29 Nov 2024 10:47:23 +0000
Message-ID: <357152.c2507553153@nixpkgs.nixlore.dev>
In-Reply-To: <357152@nixpkgs.nixlore.dev>
References: <357152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357152#issuecomment-2507553153
X-GitHub-Login: santiagocezar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sure! https://gist.github.com/santiagocezar/21a857f9cfe5fe501441ceef6db4ddbe

just noticed, that Xwayland must've been installed by home-manager, it's on my user .nix-profile.

might it be that?
