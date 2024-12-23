From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland: 0.46.1 -> 0.46.2; hyprland-qtutils: init at 0.1.1
Date: Mon, 23 Dec 2024 18:24:03 +0000
Message-ID: <367113.c2560131666@nixpkgs.nixlore.dev>
In-Reply-To: <367113@nixpkgs.nixlore.dev>
References: <367113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367113#issuecomment-2560131666
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



As you can see I got Hyprland (which includes hyprctl) in a `nix shell`, so this PR's Hyprland package should take precedence. 

> ```shell
> nix shell github:nixos/nixpkgs/refs/pull/367113/merge#hyprland                      
> 
> ```
