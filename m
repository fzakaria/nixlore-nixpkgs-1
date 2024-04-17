From: "meirisoda" <meirisoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kitty 0.34.0 causing segfault on Hyprland (unstable)
Date: Wed, 17 Apr 2024 22:32:02 +0000
Message-ID: <304662.c2062589242@nixpkgs.nixlore.dev>
In-Reply-To: <304662@nixpkgs.nixlore.dev>
References: <304662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304662#issuecomment-2062589242
X-GitHub-Login: meirisoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not exactly working, I've tried many different ways (enabling and defining it with just `programs.hyprland` and disabling home-manager's enable; using both; using just home manager and defining the package etc), but it always reverts back to a default config. There was one time it also mentioned segfault on the bottom text. I was also unable to verify the version. 
kitty did not open on any of these times. 
It is imported properly into my flake and hyprland.nix file (which includes my home-manager options that I use to configure hyprland).
