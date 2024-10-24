From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm.fetchDeps: multiple workspaces; better pnpmInstallFlags
Date: Thu, 24 Oct 2024 20:16:08 +0000
Message-ID: <350751.r2393626668@nixpkgs.nixlore.dev>
In-Reply-To: <350751@nixpkgs.nixlore.dev>
References: <350751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350751#pullrequestreview-2393626668
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Throws an eval time error when `pnpmWorkspace` is both in a package derivation and in `pnpm.fetchDeps`, and a build time error when `pnpmWorkspace` is only in the derivation, as expected. Those 3 packages build, LGTM.

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
