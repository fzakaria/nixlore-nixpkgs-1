From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wrapCC, wrapBintools: correctly cross-compile if buildPlatform != hostPlatform
Date: Thu, 18 Apr 2024 15:05:18 +0000
Message-ID: <304861.c2064146715@nixpkgs.nixlore.dev>
In-Reply-To: <304861@nixpkgs.nixlore.dev>
References: <304861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304861#issuecomment-2064146715
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the `pkgs/by-name` CI error can be ignored, since I wouldn't want to move `expand-response-params` out of `build-support` for now.
