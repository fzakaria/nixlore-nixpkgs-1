From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add unrar license and use
Date: Sat, 20 Jul 2024 17:11:34 +0000
Message-ID: <328698.c2241226280@nixpkgs.nixlore.dev>
In-Reply-To: <328698@nixpkgs.nixlore.dev>
References: <328698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328698#issuecomment-2241226280
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. There are FOSS implementations of the RAR format, such as libarchive; they may not be quite as feature‐complete as the proprietary code, but I think helping upstreams migrate to using alternative implementations would a better approach to getting Hydra to build more tools with RAR support.
