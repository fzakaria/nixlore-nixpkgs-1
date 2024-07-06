From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextcloud: drop 27, 28.0.6 -> 28.0.7, 29.0.2 -> 29.0.3
Date: Sat, 06 Jul 2024 19:48:39 +0000
Message-ID: <322397.c2211917835@nixpkgs.nixlore.dev>
In-Reply-To: <322397@nixpkgs.nixlore.dev>
References: <322397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322397#issuecomment-2211917835
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change broke the eval of `nextcloud-notify_push.tests`. Proposed the fix as:
- https://github.com/NixOS/nixpkgs/pull/325111
