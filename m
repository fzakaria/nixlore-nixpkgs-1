From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust 1.80.0 breaks some packages
Date: Sat, 10 Aug 2024 06:22:59 +0000
Message-ID: <332957.c2279661830@nixpkgs.nixlore.dev>
In-Reply-To: <332957@nixpkgs.nixlore.dev>
References: <332957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332957#issuecomment-2279661830
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> yes it's in staging-next but that doesn't have a binary cache afaik

staging-next does have a binary cache.  The whole point of it is that it's where we build packages in advance so they're available in master.  This means that, at any given time, it probably doesn't have everything cached, but you'll very rarely be doing world rebuilds with staging-next.
