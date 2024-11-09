From: "angaz" <angaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stm32cubemx: 6.11.1 -> 6.12.1
Date: Sat, 09 Nov 2024 13:08:39 +0000
Message-ID: <354655.c2466208954@nixpkgs.nixlore.dev>
In-Reply-To: <354655@nixpkgs.nixlore.dev>
References: <354655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354655#issuecomment-2466208954
X-GitHub-Login: angaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix not downloading the new src: That happens to me sometimes as well. If you updated the version string without setting the hash to "", then sometimes it gets broken. Sometimes even that doesn't help and I change the hash string to the `sha256-AAA...=` value, which does seem to fix it most of the time. I guess it's a weird caching bug.
