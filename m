From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wehat-uos: link license to prevent being garbage collected
Date: Mon, 22 Apr 2024 15:42:35 +0000
Message-ID: <305929.c2069949435@nixpkgs.nixlore.dev>
In-Reply-To: <305929@nixpkgs.nixlore.dev>
References: <305929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305929#issuecomment-2069949435
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But why?

Otherwise, if enable `nix.gc.automatic = true;` , or after a manual gc , it's need to repeat `nix-store --add-fixed sha256 license.tar.gz` before `nixos-rebuild`
