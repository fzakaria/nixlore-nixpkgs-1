From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.meilisearch` doesn't respect `system.stateVersion`
Date: Fri, 19 Jul 2024 01:51:21 +0000
Message-ID: <327978.c2237873782@nixpkgs.nixlore.dev>
In-Reply-To: <327978@nixpkgs.nixlore.dev>
References: <327978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327978#issuecomment-2237873782
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now, to workaround this, [I'm just pinning meilisearch to 1.8.3](https://github.com/sodiboo/nix-config/commit/feefe662605b0e3c84439856177277bdea365a4b) on my system until a real fix is implemented
