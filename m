From: "sciyoshi" <sciyoshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: add shell completions
Date: Sat, 13 Jul 2024 00:45:13 +0000
Message-ID: <319894.c2226588794@nixpkgs.nixlore.dev>
In-Reply-To: <319894@nixpkgs.nixlore.dev>
References: <319894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319894#issuecomment-2226588794
X-GitHub-Login: sciyoshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems more likely to be an issue with https://github.com/NixOS/nixpkgs/pull/306532. Reverting that change fixes it for me.
