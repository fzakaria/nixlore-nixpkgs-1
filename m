From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm.fetchDeps: allow overriding the pnpm version
Date: Tue, 29 Apr 2025 11:25:45 +0000
Message-ID: <402770.c2838457390@nixpkgs.nixlore.dev>
In-Reply-To: <402770@nixpkgs.nixlore.dev>
References: <402770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402770#issuecomment-2838457390
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could even have `pnpm.fetchDeps = fetchPnpmDeps` as a backwards-compatibility layer with my solution, I think.
