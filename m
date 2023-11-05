From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc bump causes reproducible buffer overflow in privoxy with minimal socks4 config
Date: Sun, 05 Nov 2023 16:45:12 +0000
Message-ID: <265654.c1793787539@nixpkgs.nixlore.dev>
In-Reply-To: <265654@nixpkgs.nixlore.dev>
References: <265654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265654#issuecomment-1793787539
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be related to #262080. (However, that issue was bisected to `glibc: 2.37-8 -> 2.37-39`)
