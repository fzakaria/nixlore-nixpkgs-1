From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm.fetchDeps: multiple workspaces; better pnpmInstallFlags
Date: Thu, 24 Oct 2024 15:24:11 +0000
Message-ID: <350751.r2393037905@nixpkgs.nixlore.dev>
In-Reply-To: <350751@nixpkgs.nixlore.dev>
References: <350751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350751#pullrequestreview-2393037905
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes LGTM! `astro-language-server`, `bash-language-server` and another pnpm package like `heroic` builds.

I started nixpkgs-review (on a different machine) and I'm getting 52 rebuilds compared to the previous 1 rebuild.

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
