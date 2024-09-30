From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enableNg causes git warning with sudo nixos-rebuild switch as root
Date: Mon, 30 Sep 2024 22:10:12 +0000
Message-ID: <325154.c2384270119@nixpkgs.nixlore.dev>
In-Reply-To: <325154@nixpkgs.nixlore.dev>
References: <325154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325154#issuecomment-2384270119
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You were right, this appears to be from [nix](https://github.com/NixOS/nix/blame/14f029dbe807b3f309340d4ca7eac7de1b108d57/src/libfetchers/git.cc#L477-L481), possibly from the switch to [libgit2](https://github.com/NixOS/nix/commit/ee36a44bf272c8cca62a2ce96a017a8150c4d35b). Apologies for the noise!
