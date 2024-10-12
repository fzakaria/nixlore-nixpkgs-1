From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xp-pen-artist-pro-14-gen-2-driver: init at 4.0.4-240815
Date: Sat, 12 Oct 2024 09:33:28 +0000
Message-ID: <347984.c2408476120@nixpkgs.nixlore.dev>
In-Reply-To: <347984@nixpkgs.nixlore.dev>
References: <347984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347984#issuecomment-2408476120
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@HangedFool thanks for the quick reply! I'll be more active today as I went to sleep soon after I opened the PR.

The last issue where it doesn't find the config.xml should be fixed now, please try again.

Nix might not pull the latest commit using the previous test command, adding `--refresh` fixes it: `sudo NIXPKGS_ALLOW_UNFREE=1 nix run github:gepbird/nixpkgs/xp-pen-init#xp-pen-artist-pro-14-gen-2-driver --impure --extra-experimental-features nix-command --extra-experimental-features flakes --refresh`

Edit: oops, looks like it segfaults, give me a few minutes
