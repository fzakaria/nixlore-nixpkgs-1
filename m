From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/public-inbox: fix test by creating Gitolite repositories
Date: Tue, 14 Jan 2025 08:57:20 +0000
Message-ID: <373522.c2589357222@nixpkgs.nixlore.dev>
In-Reply-To: <373522@nixpkgs.nixlore.dev>
References: <373522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373522#issuecomment-2589357222
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OfBorg parses attribute paths from commit messages, and "nixos/public-inbox" isn't one of them. (nixosTests.public-inbox would be though.)

@OfBorg test public-inbox
