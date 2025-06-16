From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdwarf-lite: 0.12.0 -> 2.0.0
Date: Mon, 16 Jun 2025 08:27:00 +0000
Message-ID: <413451.c2975565830@nixpkgs.nixlore.dev>
In-Reply-To: <413451@nixpkgs.nixlore.dev>
References: <413451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413451#issuecomment-2975565830
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit confused about why this package exists in the first place.

From the GitHub repo description:

> This is a minimal mirror libdwarf from https://github.com/davea42/libdwarf-code for faster cloning and configuration

So this is just a mirror of `libdwarf`. Could we instead switch everything to `libdwarf` and bump that instead?
