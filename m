From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Fri, 17 May 2024 11:27:39 +0000
Message-ID: <290715.c2117387892@nixpkgs.nixlore.dev>
In-Reply-To: <290715@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#issuecomment-2117387892
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have now added pnpm as a top-level package and moved `fetchPnpmDeps` to `pnpm.fetchDeps`. This means we can now pin pnpm (like I did with `pnpm_8`) and have versioned `fetchDeps` functions. (i.e. `pnpm_8.fetchDeps`)
