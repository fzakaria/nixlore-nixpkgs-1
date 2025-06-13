From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] scx.full: 1.0.12 -> 1.0.13
Date: Fri, 13 Jun 2025 06:08:46 +0000
Message-ID: <416262.r2923521351@nixpkgs.nixlore.dev>
In-Reply-To: <416262@nixpkgs.nixlore.dev>
References: <416262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416262#pullrequestreview-2923521351
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you amend the commits such that:

1. First one is only a version bump commit, with the required changes for it to build 
2. Second one is enabling/skipping tests
3. This one is fine

Note that you should use the actual attribute like: scx.full scx.cscheds scx.rustscheds for Ofborg to pick it up for building.
