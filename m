From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 21:58:27 +0000
Message-ID: <406740.r2879718736@nixpkgs.nixlore.dev>
In-Reply-To: <406740@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#pullrequestreview-2879718736
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Left comments.

In some places, I'm unclear on whether an attribute name is optional (that is, present or absent), nullable, or a combination of the two. I suggested using `?` instead of `... or null != null` where I thought it was safe to do so, but I may be incorrect.

This is a huge amount of work, thank you for taking this on, and I apologize again for the delays getting this reviewed.
