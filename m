From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stalwart-mail: fix incorrect config for webadmin and spam-filter
Date: Sun, 01 Jun 2025 16:28:16 +0000
Message-ID: <412054.c2927493337@nixpkgs.nixlore.dev>
In-Reply-To: <412054@nixpkgs.nixlore.dev>
References: <412054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412054#issuecomment-2927493337
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Skipped the 24.11 backport because it is not affected by this bug: it still has stalwart 0.10.7 while the bug was introduced in the 0.11.0 update.
