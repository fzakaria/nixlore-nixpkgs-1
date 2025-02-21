From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zed-editor: 0.174.5 -> 0.174.6
Date: Fri, 21 Feb 2025 09:07:53 +0000
Message-ID: <383717.c2673988082@nixpkgs.nixlore.dev>
In-Reply-To: <383717@nixpkgs.nixlore.dev>
References: <383717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383717#issuecomment-2673988082
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if we're suddenly running into [this config](https://github.com/zed-industries/zed/blob/4871d3c9e761eee43645283fb319162a846f8ff9/.cargo/config.toml#L9), although that's been set for 8 months already.

Edit:
That appears to be it. This builds fine on x86_64-linux, without clang:

https://github.com/NixOS/nixpkgs/compare/master...niklaskorz:nixpkgs:zed-linux-linker
