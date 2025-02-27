From: "jcdickinson" <jcdickinson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: 8.0.8 -> 9.0.0
Date: Thu, 27 Feb 2025 00:21:26 +0000
Message-ID: <384150.c2686500739@nixpkgs.nixlore.dev>
In-Reply-To: <384150@nixpkgs.nixlore.dev>
References: <384150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384150#issuecomment-2686500739
X-GitHub-Login: jcdickinson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `openscad` needs to be added to `nativeCheckInputs` (in `kikit`), I'm not sure if that will need to be done to get 385032 merged too.

I must have messed up the manual patching, this is not happening now that I've rebased on the real merge. The home dir hook seemingly isn't required either.
