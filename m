From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprland-qtutils: 0.1.2 -> 0.1.3
Date: Sat, 18 Jan 2025 10:54:12 +0000
Message-ID: <374717.c2599668983@nixpkgs.nixlore.dev>
In-Reply-To: <374717@nixpkgs.nixlore.dev>
References: <374717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374717#issuecomment-2599668983
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You raise a good point. I forgot we also have to include hyprland-qt-support now. https://github.com/hyprwm/hyprland-qtutils/blob/main/nix/default.nix#L35.

I'll update this manually I guess.
