From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-packages: substitue /usr/share with /run/current-system/sw/share
Date: Thu, 10 Apr 2025 16:36:15 +0000
Message-ID: <397209.rc2037830996@nixpkgs.nixlore.dev>
In-Reply-To: <397209.patch.9c2b8f98b7be@nixpkgs.nixlore.dev>
References: <397209@nixpkgs.nixlore.dev> <397209.patch.9c2b8f98b7be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397209#discussion_r2037830996
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-greeter/package.nix b/pkgs/by-name/co/cosmic-greeter/package.nix

False flag. This checks $XDG_BASE_DIRS so not necessary.
