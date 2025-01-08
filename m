From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyfa: add desktop-item
Date: Wed, 08 Jan 2025 01:21:18 +0000
Message-ID: <371912.c2576522744@nixpkgs.nixlore.dev>
In-Reply-To: <371912@nixpkgs.nixlore.dev>
References: <371912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371912#issuecomment-2576522744
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I also figured out that I can just check if the desktop file is actually being generated in out/share/applications that this is already enough indication.

Also my system was already setup to checkout one of my branches anyways so I just changed the ref and factorio to pyfa and everything was running :D
