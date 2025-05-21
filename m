From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/meilisearch: use meilisearch_1_11 for stateVersion below 25.05
Date: Wed, 21 May 2025 17:49:23 +0000
Message-ID: <409336.c2898768353@nixpkgs.nixlore.dev>
In-Reply-To: <409336@nixpkgs.nixlore.dev>
References: <409336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409336#issuecomment-2898768353
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No security fixes on old versions so far that ive seen for at least the last 20 versions.

Once everyone has switched to 1.14, the experimental update flag should work for everyone, so after that future updates should be possible for everyone. Let me know if you think ive missed something.
