From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rsync build varies according to kernel cmdline ipv6.disable
Date: Sat, 30 Nov 2024 14:56:37 +0000
Message-ID: <360152.c2508986702@nixpkgs.nixlore.dev>
In-Reply-To: <360152@nixpkgs.nixlore.dev>
References: <360152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360152#issuecomment-2508986702
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. I'm seeing the build id vary in curl so I can't confirm whether the same fix is an improvement there; I'm not seeing the text section vary though, suggesting that at least for now curl is invariant of ipv6.disable.
