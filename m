From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rocmPackages: extend ISA compatibility
Date: Mon, 22 Apr 2024 18:24:36 +0000
Message-ID: <298388.r2015493437@nixpkgs.nixlore.dev>
In-Reply-To: <298388@nixpkgs.nixlore.dev>
References: <298388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298388#pullrequestreview-2015493437
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is looking good!

I have tested this branch with an RX 6600 and a RX 7600 XT and ROCm attribute of the upstream llama.cpp flake.

There are effectively two comment threads with open questions left.
I think we can probably resolve those without any code changes.
