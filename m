From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gitbutler (0.14.13) (macos)
Date: Mon, 31 Mar 2025 18:08:02 +0000
Message-ID: <394068.c2767014526@nixpkgs.nixlore.dev>
In-Reply-To: <394068@nixpkgs.nixlore.dev>
References: <394068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394068#issuecomment-2767014526
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have to *disable* (or relax) the sandbox. I know, weird.
But the default nix sandbox profile isn't whitelisting a file that's supposed to be whitelisted.
See https://github.com/NixOS/nixpkgs/issues/394972
