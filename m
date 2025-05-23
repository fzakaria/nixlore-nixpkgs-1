From: "nyukuru" <nyukuru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dunst: init module
Date: Fri, 23 May 2025 16:21:12 +0000
Message-ID: <387511.rc2104975696@nixpkgs.nixlore.dev>
In-Reply-To: <387511.rc2102903137@nixpkgs.nixlore.dev>
References: <387511@nixpkgs.nixlore.dev> <387511.rc2102903137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387511#discussion_r2104975696
X-GitHub-Login: nyukuru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dunst/package.nix b/pkgs/by-name/du/dunst/package.nix

I changed it because I was under the impression that without the flag changed then it would not be able to source a config from outside the derivation and I didn't necessarily want to cause rebuilds whenever the config is updated.
