From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Searxng rework, searxng: 0-unstable-2025-07-08 -> 0-unstable-2025-07-11
Date: Tue, 15 Jul 2025 13:47:53 +0000
Message-ID: <346777.r3020403411@nixpkgs.nixlore.dev>
In-Reply-To: <346777@nixpkgs.nixlore.dev>
References: <346777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346777#pullrequestreview-3020403411
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

tested and looks good.

we need to think about migrating from redis to valkey though as soon as our searxng package is updated (see https://github.com/searxng/searxng/discussions/4986) but this is not yet the case

Reviewed-by: 999eagle <999eagle@users.noreply.github.com>
