From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustdesk-flutter
Date: Sat, 22 Mar 2025 11:45:31 +0000
Message-ID: <391971.c2745232549@nixpkgs.nixlore.dev>
In-Reply-To: <391971@nixpkgs.nixlore.dev>
References: <391971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391971#issuecomment-2745232549
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duplicate of https://github.com/NixOS/nixpkgs/issues/389638

Unfortunately the fix needs to go to staging, meaning it will be at least a few weeks until this is fixed in unstable.

For now I recommend pinning it to stable nixpkgs or to an older unstable version ([flake example](https://github.com/gepbird/dotfiles/commit/1cf0371bbafae278bd6758d8f98e6df051948ca6)), or temporarily disabling this package in your config.
