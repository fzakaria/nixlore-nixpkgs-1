From: "Samyak2" <Samyak2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustfmt broken on macOS Darwin with Library not loaded: @rpath/librustc_driver-fd9e092a1dc273d5.dylib
Date: Fri, 15 Dec 2023 15:20:21 +0000
Message-ID: <273920.c1858048690@nixpkgs.nixlore.dev>
In-Reply-To: <273920@nixpkgs.nixlore.dev>
References: <273920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273920#issuecomment-1858048690
X-GitHub-Login: Samyak2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, clippy wasn't working either.

Opened a PR to fix both: https://github.com/NixOS/nixpkgs/pull/274482

Thank you for the help!
