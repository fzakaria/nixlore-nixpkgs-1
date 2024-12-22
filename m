From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland: 0.46.1 -> 0.46.2; hyprland-qtutils: init at 0.1.1
Date: Sun, 22 Dec 2024 21:24:39 +0000
Message-ID: <367113.c2558605705@nixpkgs.nixlore.dev>
In-Reply-To: <367113@nixpkgs.nixlore.dev>
References: <367113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367113#issuecomment-2558605705
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure. @kolaente do you mind creating the package in a new commit (nix file can be adapted from [upstream](https://github.com/hyprwm/hyprland-qtutils/blob/3833097e50473a152dd614d4b468886840b4ea78/nix/default.nix)) and adding me as a maintainer (along with yourself, if you want)? After that, add hyprland-qtutils to hyprland's `buildInputs`.
