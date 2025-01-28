From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] team-list: create Hyprland team
Date: Tue, 28 Jan 2025 16:31:12 +0000
Message-ID: <377573.c2619498712@nixpkgs.nixlore.dev>
In-Reply-To: <377573@nixpkgs.nixlore.dev>
References: <377573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377573#issuecomment-2619498712
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or were you just going to update each package?

Doing that. 

For owners, I do not think we should take ownership of `pkgs/by-name/hy/hypr*`, as there are a lot of packages either not "officially" part of Hyprland ecosystem, or just wholly a [package for different purpose](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/hy/hyprspace/package.nix#L50).
