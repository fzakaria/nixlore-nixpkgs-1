From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: Provide overrideStrategy option for systemd-networkd units
Date: Sat, 11 May 2024 15:49:50 +0000
Message-ID: <310493.c2105938124@nixpkgs.nixlore.dev>
In-Reply-To: <310493@nixpkgs.nixlore.dev>
References: <310493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310493#issuecomment-2105938124
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is relevant to configuring systemd-networkd inside NixOS containers, because the container network interface name does not match upstream systemd.

You can define a fresh unit that is higher up in the directory listing (i.e. has `0-foo.network`).
Also IIRC you can't override networkd units. Did you check whether this actually works for systemd?
