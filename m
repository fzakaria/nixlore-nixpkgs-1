From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cryptsetup: can't load `libcryptsetup-token-systemd*.so`
Date: Mon, 20 Jan 2025 16:12:21 +0000
Message-ID: <375335.c2602808861@nixpkgs.nixlore.dev>
In-Reply-To: <375335@nixpkgs.nixlore.dev>
References: <375335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375335#issuecomment-2602808861
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is extra annoying because `cryptsetup` usually is run with `sudo`, so I can't set `LD_LIBRARY_PATH` for it.
