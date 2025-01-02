From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orca-slicer: fix gcc14
Date: Thu, 02 Jan 2025 14:55:32 +0000
Message-ID: <369729.c2567898553@nixpkgs.nixlore.dev>
In-Reply-To: <369729@nixpkgs.nixlore.dev>
References: <369729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369729#issuecomment-2567898553
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well yes, that isn't going to work. Mesa version needs to match. You could hack around this by building mesa.drivers from this same revision and `LD_PRELOAD`ing the relevant driver's `.so`.
