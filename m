From: "lukaswrz" <lukaswrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rsync: init module
Date: Mon, 05 May 2025 17:25:26 +0000
Message-ID: <403759.c2851729627@nixpkgs.nixlore.dev>
In-Reply-To: <403759@nixpkgs.nixlore.dev>
References: <403759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403759#issuecomment-2851729627
X-GitHub-Login: lukaswrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this module currently relies on `lib.cli.toGNUCommandLine` for its `settings` option, it would be ideal to get #404233 merged first.
