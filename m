From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Hetzner Cloud image builder
Date: Wed, 28 Jan 2026 22:03:11 +0000
Message-ID: <375551.c3814160475@nixpkgs.nixlore.dev>
In-Reply-To: <375551@nixpkgs.nixlore.dev>
References: <375551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375551#issuecomment-3814160475
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> leave ipv6 configuration to the user at this time.

A functioning IP stack in your VPS image is not a niche feature that only 5 people need.

I think cloud-init is worth exploring. If it's too much trouble though, these few hundred lines of go aren't the worst thing in the world. They could possibly just live in-tree though.
