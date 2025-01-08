From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] python312Packages.python-telegram-bot: 21.7 -> 21.9
Date: Wed, 08 Jan 2025 18:31:28 +0000
Message-ID: <372155.c2578352689@nixpkgs.nixlore.dev>
In-Reply-To: <372155@nixpkgs.nixlore.dev>
References: <372155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372155#issuecomment-2578352689
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd defend backporting this as this is a wrapper for some API

Probably they use semver so we can count on it not having breaking changes.
