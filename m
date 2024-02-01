From: "lasers" <lasers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx: 1.1.1102 -> 1.1.1154
Date: Thu, 01 Feb 2024 23:24:52 +0000
Message-ID: <278605.c1922466810@nixpkgs.nixlore.dev>
In-Reply-To: <278605@nixpkgs.nixlore.dev>
References: <278605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278605#issuecomment-1922466810
X-GitHub-Login: lasers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is problematic because of wrappers... Do we pick `Ryujinx`, `Ryujinx.Ava`, or `Ryujinx.Headless.SDL2`?  I put in  `Ryujinx.Wrapper` for now... I tested it with `dex` and it launched the game fine. 

I'm guessing this should be decoupled into separate packages so `Ryujinx.sh` would work fine without individual wrappers. Not something I can do as I barely know nix. Also, an issue with `gamemode`. Can you look into this for next Ryujinx PR?
