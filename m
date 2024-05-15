From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama 0.1.31 -> 0.1.33
Date: Wed, 15 May 2024 03:53:03 +0000
Message-ID: <309330.c2111530986@nixpkgs.nixlore.dev>
In-Reply-To: <309330@nixpkgs.nixlore.dev>
References: <309330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309330#issuecomment-2111530986
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volfyd I tried setting `HSA_OVERRIDE_GFX_VERSION` to `10.3.0`, but that seemed to have no effect. For reference, I have an rx 6950 xt, and it's worked correctly with previous versions of ollama.

Have you tested the changes on [my branch](https://github.com/abysssol/nixpkgs/tree/ollama-update-0.1.37) to see if they work for you? If it doesn't work, then I must have just set something up wrong, but if it does work for you then there must be some strange hardware specific incompatibility.
