From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Helix causes Illegal instruction on aarch64-linux
Date: Sun, 12 Jan 2025 17:39:04 +0000
Message-ID: <373101.c2585845963@nixpkgs.nixlore.dev>
In-Reply-To: <373101@nixpkgs.nixlore.dev>
References: <373101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373101#issuecomment-2585845963
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ladas552: 

Can you provide the exact nixpkgs commit you are using, and the `hx` hash? I cannot reproduce in `qemu` using either `nixos-24.11` or `master`. Also some info about the exact hardware you are running on would help.
