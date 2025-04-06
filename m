From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pkgs/top-level/config.nix: add selinux support
Date: Sun, 06 Apr 2025 07:19:31 +0000
Message-ID: <396168.c2781280620@nixpkgs.nixlore.dev>
In-Reply-To: <396168@nixpkgs.nixlore.dev>
References: <396168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396168#issuecomment-2781280620
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd prefer if this would sit in a downstream branch until at least we have something working.

Yeah, that's sort of what's going on until things hit upstream.

> All these global options in there are enabling support for something that's tested somehow, and this is not.

At least for systemd, it is tested. I can test these more once I have more progress on this.
