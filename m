From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia.withPackages: fix transitive weak-deps resolving
Date: Fri, 08 Aug 2025 12:41:45 +0000
Message-ID: <278602.c3167759068@nixpkgs.nixlore.dev>
In-Reply-To: <278602@nixpkgs.nixlore.dev>
References: <278602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278602#issuecomment-3167759068
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The existing code has ways of determining what's a weak dep. I have a solution in mind where we don't actually resolve the weak deps to a specific version (since that causes these conflicts), but just provide the metadata for all versions in the generated registry. I'll follow up if that ends up working...
