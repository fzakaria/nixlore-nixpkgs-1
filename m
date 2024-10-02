From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: fix system authentication
Date: Wed, 02 Oct 2024 00:59:47 +0000
Message-ID: <339384.c2387414808@nixpkgs.nixlore.dev>
In-Reply-To: <339384@nixpkgs.nixlore.dev>
References: <339384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339384#issuecomment-2387414808
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of fixing bitwarden's native messaging host installer, maybe we should use nix's firefox packages' `nativeMessagingHosts` argument?

https://github.com/NixOS/nixpkgs/blob/8b832758af5773048aae830eb55cb11bb572266c/pkgs/applications/networking/browsers/firefox/wrapper.nix#L38

I hate to keep bikeshedding this, but this seems like the method that other packages, like `plasma-browser-integration` and other password managers use for this, and could simplify the discussion above.
