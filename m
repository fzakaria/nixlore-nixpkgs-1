From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel-launcher: init at 7.8.0
Date: Thu, 14 Nov 2024 20:16:17 +0000
Message-ID: <321115.c2477327377@nixpkgs.nixlore.dev>
In-Reply-To: <321115@nixpkgs.nixlore.dev>
References: <321115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321115#issuecomment-2477327377
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> now getting: failed to install emulator core

Strange — it shouldn't even need to install any. Can you check `~/.local/share/parallel-launcher/retroarch.cfg` and check if any entry looks off?
