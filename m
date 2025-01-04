From: "corbinwunderlich" <corbinwunderlich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpraWithNvenc: add nvjpeg support
Date: Sat, 04 Jan 2025 22:43:20 +0000
Message-ID: <370396.c2571430470@nixpkgs.nixlore.dev>
In-Reply-To: <370396@nixpkgs.nixlore.dev>
References: <370396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370396#issuecomment-2571430470
X-GitHub-Login: corbinwunderlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I can't test the additions as I don't have suitable hardware. But I can attest that [2f11ac3](https://github.com/NixOS/nixpkgs/commit/2f11ac321fd003dad9841c2c2b6d6c89188cb8d6) functions normally in my (non-nvenc) setup.
> 
> 
> 
> I have a 3060 but idk how can I test it locally.

I've tested it with my 2060. You can test it by running `xpra nvinfo` or `xpra start --video-encoders=nvjpeg -d nvjpeg` then attaching to it with `xpra attach`
