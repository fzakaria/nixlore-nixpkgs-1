From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cc-wrapper: spurious and repeated `--target` warnings when building packages with ghc on macOS
Date: Fri, 25 Apr 2025 17:24:09 +0000
Message-ID: <389038.c2831002812@nixpkgs.nixlore.dev>
In-Reply-To: <389038@nixpkgs.nixlore.dev>
References: <389038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389038#issuecomment-2831002812
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the patience, we've been able to test #393213 in our setup now that it's in `nixos-unstable` and it does appear to fix this issue! Let's close this! Thanks everyone for all the work!
