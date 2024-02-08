From: "sefidel" <sefidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflared: 2023.10.0 -> 2024.1.5
Date: Thu, 08 Feb 2024 10:23:03 +0000
Message-ID: <286467.c1933769887@nixpkgs.nixlore.dev>
In-Reply-To: <286467@nixpkgs.nixlore.dev>
References: <286467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286467#issuecomment-1933769887
X-GitHub-Login: sefidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is it possible to just to pull in patches against upstream go

There's multiple changes done to the codebase, I think that pulling the whole fork causes less maintenance burden than managing multiple patches.

> is it possible to write a nixosTest to prevent a regression like before

We could try creating a Quick(ephemeral) tunnel and test the connectivity.
