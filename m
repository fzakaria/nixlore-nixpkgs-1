From: "mdietrich16" <mdietrich16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to remove Open WebUI due to read-only systemd symlink in NixOS
Date: Thu, 06 Mar 2025 08:53:36 +0000
Message-ID: <386171.c2703201188@nixpkgs.nixlore.dev>
In-Reply-To: <386171@nixpkgs.nixlore.dev>
References: <386171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386171#issuecomment-2703201188
X-GitHub-Login: mdietrich16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really have no idea, but is there an "old" generation from a previous nixos-rebuild or some other gc root (devshell or something?) dependent on that? Maybe you can check the roots preventing collection with `nix-tree`, `nix-visualize` or other (third-party) tools.
