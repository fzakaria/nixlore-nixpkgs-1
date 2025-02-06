From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.python-on-whales @ 0.75.1
Date: Thu, 06 Feb 2025 22:34:57 +0000
Message-ID: <379906.c2641277865@nixpkgs.nixlore.dev>
In-Reply-To: <379906@nixpkgs.nixlore.dev>
References: <379906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379906#issuecomment-2641277865
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot reproduce this issue on x86_64-Linux (`nix build nixpkgs/master#python312Packages.python-on-whales` succeeds) - can you confirm this occurs outside the context of nixpkgs-review?
