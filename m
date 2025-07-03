From: "cynicsketch" <cynicsketch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/sddm: sddm fails to launch when built with ca-derivations
Date: Thu, 03 Jul 2025 02:16:45 +0000
Message-ID: <416198.c3030295542@nixpkgs.nixlore.dev>
In-Reply-To: <416198@nixpkgs.nixlore.dev>
References: <416198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416198#issuecomment-3030295542
X-GitHub-Login: cynicsketch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1

Can confirm that SDDM fails to start when wayland is enabled. Plasma wayland session works fine, but SDDM must use X on NixOS unstable as of July 2, 2025.

Edit:
Nevermind. Unsure if this is the exact same issue, but SDDM is just broken.
