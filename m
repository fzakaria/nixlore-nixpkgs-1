From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luanti-{client,server}: 5.11 -> 5.12
Date: Tue, 03 Jun 2025 20:52:39 +0000
Message-ID: <413297.c2937158522@nixpkgs.nixlore.dev>
In-Reply-To: <413297@nixpkgs.nixlore.dev>
References: <413297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413297#issuecomment-2937158522
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then that explains it: without SDL, luanti runs under xwayland at a lower resolution and then gets scaled up, so it does less work and runs faster but appears pixelated. To get the same effect (but better looking!) in wayland you can increase the `undersampling` luanti setting
