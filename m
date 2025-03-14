From: "boomshroom" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: fix the install script
Date: Fri, 14 Mar 2025 21:00:39 +0000
Message-ID: <389899.c2725749989@nixpkgs.nixlore.dev>
In-Reply-To: <389899@nixpkgs.nixlore.dev>
References: <389899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389899#issuecomment-2725749989
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Preliminary tests in a python repl suggest that the change _should_ work, but actually testing it for real would either mean trying to apply the patch to nixpkgs-unstable, or building 2409 separate paths without a binary cache, so it'll be a bit longer before I can actually give a definitive result.
