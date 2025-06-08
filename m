From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prettier: Migrate from nodePackages
Date: Sun, 08 Jun 2025 21:01:28 +0000
Message-ID: <412589.c2954274417@nixpkgs.nixlore.dev>
In-Reply-To: <412589@nixpkgs.nixlore.dev>
References: <412589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412589#issuecomment-2954274417
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it be better to install everything to `lib/node_modules/prettier` for better compatibility with the old npm2nix version?
