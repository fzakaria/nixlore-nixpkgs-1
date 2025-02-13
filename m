From: "obreitwi" <obreitwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm.fetchDeps: ensure consistent hashes by setting file permissions after fetching
Date: Thu, 13 Feb 2025 10:48:29 +0000
Message-ID: <350063.c2656207618@nixpkgs.nixlore.dev>
In-Reply-To: <350063@nixpkgs.nixlore.dev>
References: <350063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350063#issuecomment-2656207618
X-GitHub-Login: obreitwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gepbird Just double checked: With `pnpm 10.2.1` we can still can reproduce the issue.

* Locally and in GH actions runner Ubuntu 24.04 we get different hashes for `fetchDeps`.
* When applying the patch GH actions can reproduce the same hash.

Unfortunately, I did not have time to investigate what causes these wrong permissions in the runner any further.
