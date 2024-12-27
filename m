From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty: init at 1.0.0
Date: Fri, 27 Dec 2024 06:05:48 +0000
Message-ID: <368404.c2563356562@nixpkgs.nixlore.dev>
In-Reply-To: <368404@nixpkgs.nixlore.dev>
References: <368404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368404#issuecomment-2563356562
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you add this to `nixos/tests/terminal-emulators.nix` and add the resulting test to `passthru.tests`?

I tried for a while to get this to work but was not able to. It may be my lack of understanding of what's needed here or possibly there's something upstream in Ghostty that needs to be fixed. In either case I don't want to hold up the package for this. I'll work on it in a subsequent patch.
