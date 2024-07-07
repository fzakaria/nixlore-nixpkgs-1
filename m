From: "scottbot95" <scottbot95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overlays have incorrect `stdenv.hostPlatform` starting in NixOS 24.05
Date: Sun, 07 Jul 2024 18:22:35 +0000
Message-ID: <325318.c2212530512@nixpkgs.nixlore.dev>
In-Reply-To: <325318@nixpkgs.nixlore.dev>
References: <325318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325318#issuecomment-2212530512
X-GitHub-Login: scottbot95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That said while there may be a workaround in this particular use-case, I am much more concerned about the bigger picture here. It would seem (unless I'm misunderstanding something) that NixOS is for some reason _changing_ the `hostPlatform` in the middle of evaluation and that this appears to be an undocumented change introduced in NixOS 24.05 (I can't find any reference to this in [the release notes](https://nixos.org/manual/nixos/stable/release-notes)).
