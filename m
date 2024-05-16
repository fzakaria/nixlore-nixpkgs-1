From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnvBubblewrap: allow more varied $DISPLAY syntax
Date: Thu, 16 May 2024 15:24:49 +0000
Message-ID: <312241.c2115545275@nixpkgs.nixlore.dev>
In-Reply-To: <312241@nixpkgs.nixlore.dev>
References: <312241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312241#issuecomment-2115545275
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This now is pretty much what Flatpak does. There is a link to the relevant code earlier in the .nix file. I just looked through it and our behavior seems to match now, at least for local sockets.
