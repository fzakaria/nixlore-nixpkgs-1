From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: validate at build-time
Date: Sun, 26 Jan 2025 21:30:09 +0000
Message-ID: <377075.c2614598842@nixpkgs.nixlore.dev>
In-Reply-To: <377075@nixpkgs.nixlore.dev>
References: <377075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377075#issuecomment-2614598842
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We used to have this done in the build phase (which, in my opinion, is a better place to have it) before it was removed in 27b7132e811addbe6dad8e07daf90b23bc86d3a1 (because the way it was done caused an import from derivation, but I think it can be easily adapted). How about doing the check in the build phase?
