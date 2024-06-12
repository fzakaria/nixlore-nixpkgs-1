From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] open-webui: 0.3.2 -> 0.3.3
Date: Wed, 12 Jun 2024 15:18:46 +0000
Message-ID: <319304.c2163306597@nixpkgs.nixlore.dev>
In-Reply-To: <319304@nixpkgs.nixlore.dev>
References: <319304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319304#issuecomment-2163306597
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure which packages propagate them

I mean, they are in `open-webui` already :)

- `extract_msg`: https://github.com/NixOS/nixpkgs/blob/7d13180fd17c2f2489742830b3a55fc765328e92/pkgs/by-name/op/open-webui/package.nix#L77
- `pydub`: https://github.com/NixOS/nixpkgs/blob/7d13180fd17c2f2489742830b3a55fc765328e92/pkgs/by-name/op/open-webui/package.nix#L97
