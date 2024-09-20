From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] default-gcc-version: Remove conditional for vc4 and relibc
Date: Fri, 20 Sep 2024 00:53:25 +0000
Message-ID: <343146.c2362500843@nixpkgs.nixlore.dev>
In-Reply-To: <343146@nixpkgs.nixlore.dev>
References: <343146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343146#issuecomment-2362500843
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Vc4 support hasn't been completely ripped out yet so let's not remove other conditionals

Right; was just wondering if it was somehow a proxy for a GCC 6‐specific thing considering the otherwise‐unlikely pairing of VC4 and Redox.
