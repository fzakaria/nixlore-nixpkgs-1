From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm.fetchDeps: ensure consistent permissions, add versioning
Date: Wed, 09 Jul 2025 15:35:43 +0000
Message-ID: <422975.r3002047576@nixpkgs.nixlore.dev>
In-Reply-To: <422975@nixpkgs.nixlore.dev>
References: <422975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422975#pullrequestreview-3002047576
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the first commit causes every pnpm package to fail evaluating. Perhaps we should first add the arg and default it to 1, then do the treewide change and then enforce setting the arg
