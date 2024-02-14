From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: `playwright-driver`: package Firefox and Webkit
Date: Wed, 14 Feb 2024 17:31:36 +0000
Message-ID: <288826.c1944290108@nixpkgs.nixlore.dev>
In-Reply-To: <288826@nixpkgs.nixlore.dev>
References: <288826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288826#issuecomment-1944290108
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

chromium is patchless while firefox had to carry some patch, + additional builds probably so that's a whole other level of commitment. Might be best to just patch with nix-ld (if that's possible) the proposed firefox (or run it in docker ?). Else feel free to takeover https://github.com/NixOS/nixpkgs/pull/197899
