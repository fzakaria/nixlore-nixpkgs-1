From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm.fetchDeps: ensure consistent hashes by setting file permissions after fetching
Date: Thu, 13 Feb 2025 11:28:20 +0000
Message-ID: <350063.c2656309213@nixpkgs.nixlore.dev>
In-Reply-To: <350063@nixpkgs.nixlore.dev>
References: <350063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350063#issuecomment-2656309213
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting that it still happens with pnpm 10.

> Unfortunately, I did not have time to investigate what causes these wrong permissions in the runner any further.

That's fine, you already spent a lot of time with this problem. I suggest making these permission changes only for pnpm 10 and mentioning it in the release notes that `pnpm_10` hashes will change. So far no packages in nixpkgs use this version, perhaps a few PRs. And maybe a few out-of-tree packages (like yours) are affected.
