From: "v3rm1n0" <v3rm1n0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Nvidia X11
Date: Sun, 05 Jan 2025 21:45:55 +0000
Message-ID: <371259.c2571760662@nixpkgs.nixlore.dev>
In-Reply-To: <371259@nixpkgs.nixlore.dev>
References: <371259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371259#issuecomment-2571760662
X-GitHub-Login: v3rm1n0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically what @Kiskae said and I thing I may found your faulty code here:

https://github.com/fschn90/nixos/blob/main/hosts/oide/configuration.nix#L43-L50
