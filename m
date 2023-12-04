From: "stianlagstad" <stianlagstad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Obsidian shader error on nixos 24.05
Date: Mon, 04 Dec 2023 08:49:39 +0000
Message-ID: <270699.c1838088569@nixpkgs.nixlore.dev>
In-Reply-To: <270699@nixpkgs.nixlore.dev>
References: <270699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270699#issuecomment-1838088569
X-GitHub-Login: stianlagstad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar to https://github.com/NixOS/nixpkgs/issues/244742. One of these may help:
- Start obsidian with: `obsidian --disable-gpu`
- Do `rm -rf ~/.config/obsidian/GPUCache/` as suggested above
