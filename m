From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appium-inspector: 2024.12.1 -> 2025.3.1
Date: Mon, 24 Mar 2025 12:09:06 +0000
Message-ID: <391819.c2747912426@nixpkgs.nixlore.dev>
In-Reply-To: <391819@nixpkgs.nixlore.dev>
References: <391819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391819#issuecomment-2747912426
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try changing `inherit (electron.meta) platforms;` to `platforms = lib.platforms.linux;` (ofborg tries to build on darwin too)
