From: "refi64" <refi64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lima: 1.0.7 -> 1.1.1 with extracting lima-additional-guestagents
Date: Tue, 10 Jun 2025 01:22:40 +0000
Message-ID: <415093.r2911727140@nixpkgs.nixlore.dev>
In-Reply-To: <415093@nixpkgs.nixlore.dev>
References: <415093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415093#pullrequestreview-2911727140
X-GitHub-Login: refi64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it might be worth adding a comment into the actual .nix that mentions that you just need to install both packages (or otherwise make them part of the same symlink tree) in order for additional-guestagents to take effect? without that context, it can be a bit confusing.
