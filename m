From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos-option: rewrite as a nix script, 2nd try
Date: Mon, 30 Dec 2024 10:40:03 +0000
Message-ID: <369151.c2565306861@nixpkgs.nixlore.dev>
In-Reply-To: <369151@nixpkgs.nixlore.dev>
References: <369151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369151#issuecomment-2565306861
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thiagokokada I believe these installers have some build dependencies injected into the build closure so they can install nixos offline. You might have pushed some new dependencies that you now also have to add to make the test work.

Yes, that much I know. What is not clear to me is where I need to add the new dependencies, and why e.g.: `curl` is failing when it is already injected in the `installer` node closure.
