From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] font-{alias,util}, gccmakedep, libp{ciacces,threadstub}s: refactor and migrate to pkgs/by-name from xorg namespace
Date: Tue, 22 Apr 2025 18:25:45 +0000
Message-ID: <369520.c2822141445@nixpkgs.nixlore.dev>
In-Reply-To: <369520@nixpkgs.nixlore.dev>
References: <369520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369520#issuecomment-2822141445
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i remove `hardeningDisable = ["bindnow" "relro"]` for all packages
lets see if the ci catches anything
