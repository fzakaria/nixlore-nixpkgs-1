From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/activation, switch-to-configuration-ng, doc: improve NIXOS_LUSTRATE installation experience
Date: Sat, 30 Nov 2024 00:20:49 +0000
Message-ID: <349049.c2508750367@nixpkgs.nixlore.dev>
In-Reply-To: <349049@nixpkgs.nixlore.dev>
References: <349049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349049#issuecomment-2508750367
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The other annoyance is going back to re-create the system closure if the ESP mount point wasn't right. You have to change the ownership of `/nix` back again to do so, which is somewhat unobvious, and definitely tedious. I should probably move discussion of verifying the mount point's correctness to the "edit configuration" step.
