From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sockdump: unstable-2023-09-16 -> unstable-2023-12-11
Date: Wed, 20 Mar 2024 14:05:50 +0000
Message-ID: <297242.c2009657202@nixpkgs.nixlore.dev>
In-Reply-To: <297242@nixpkgs.nixlore.dev>
References: <297242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297242#issuecomment-2009657202
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified that `nixosTests.nscd` now doesn't just burp a python exception into the logs, but successfully runs. Thanks!
