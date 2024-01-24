From: "haru02w" <haru02w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-vaapi-driver
Date: Wed, 24 Jan 2024 01:49:45 +0000
Message-ID: <282716.c1907215562@nixpkgs.nixlore.dev>
In-Reply-To: <282716@nixpkgs.nixlore.dev>
References: <282716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282716#issuecomment-1907215562
X-GitHub-Login: haru02w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My nix-store was corrupted. In the live iso, I mounted the partitions of the system, ran `sudo rm -Rf /nix` and `nixos-install --flake repo#target`, and reboot. Everything is working now
