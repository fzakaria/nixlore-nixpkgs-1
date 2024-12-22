From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland: 0.46.1 -> 0.46.2; hyprland-qtutils: init at 0.1.1
Date: Sun, 22 Dec 2024 23:44:49 +0000
Message-ID: <367113.rc1895099619@nixpkgs.nixlore.dev>
In-Reply-To: <367113.r2519722723@nixpkgs.nixlore.dev>
References: <367113@nixpkgs.nixlore.dev> <367113.r2519722723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367113#discussion_r1895099619
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

Besides the typo, this is not needed at all. Packages in `pkgs/by-name` are automatically `callPackage`d.
