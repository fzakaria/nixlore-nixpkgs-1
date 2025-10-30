From: "sapphire-arches" <sapphire-arches@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cynthion: build FPGA bitstreams
Date: Thu, 30 Oct 2025 09:27:23 +0000
Message-ID: <418303.c3466904153@nixpkgs.nixlore.dev>
In-Reply-To: <418303@nixpkgs.nixlore.dev>
References: <418303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418303#issuecomment-3466904153
X-GitHub-Login: sapphire-arches
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry it took me so long to get back to this. Rebased on top of my `sby` update so that needs to be merged first. This fixes build problems from upstream by disabling a couple of platforms which isn't great but can be reverted by the next update.
