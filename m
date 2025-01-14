From: "da-luce" <da-luce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] astroterm: init at 1.0.4, maintainers: add da-luce
Date: Tue, 14 Jan 2025 19:48:31 +0000
Message-ID: <373316.c2590973186@nixpkgs.nixlore.dev>
In-Reply-To: <373316@nixpkgs.nixlore.dev>
References: <373316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373316#issuecomment-2590973186
X-GitHub-Login: da-luce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you set `-no-pie` somewhere in your build? We are planning to enable PIE by default soon.

Yeah. The `argtable3` library on Homebrew for Linux is non-PIC, so the only fix I found for that was to make my own code non-PIC.
