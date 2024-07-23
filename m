From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-desktop-portal-hyprland: 1.3.2 -> 1.3.3
Date: Tue, 23 Jul 2024 16:50:22 +0000
Message-ID: <329152.c2245745948@nixpkgs.nixlore.dev>
In-Reply-To: <329152@nixpkgs.nixlore.dev>
References: <329152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329152#issuecomment-2245745948
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, we need to backport https://github.com/NixOS/nixpkgs/pull/322933.
Looks like Vaxry forgot to update the version requirement for pipewire.
