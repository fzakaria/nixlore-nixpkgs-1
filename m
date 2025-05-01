From: "ilyagr" <ilyagr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nh: update derivation hashes
Date: Thu, 01 May 2025 18:56:15 +0000
Message-ID: <403390.c2845499777@nixpkgs.nixlore.dev>
In-Reply-To: <403390@nixpkgs.nixlore.dev>
References: <403390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403390#issuecomment-2845499777
X-GitHub-Login: ilyagr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but isn't it supposed to build from source that's ultimately downloaded from upstream (GitHub)? How could it find the source with the old SHA-256 hash at the new URL/tag/commit id?

I can understand something could be cached on my machine, but what about Hydra/CI/other reviewers' machines?
