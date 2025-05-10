From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dependabot-cli.withDockerImages: fix build
Date: Sat, 10 May 2025 22:11:47 +0000
Message-ID: <405991.r2831073803@nixpkgs.nixlore.dev>
In-Reply-To: <405991@nixpkgs.nixlore.dev>
References: <405991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405991#pullrequestreview-2831073803
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM, can we also set `# nixpkgs-update: no auto update` on `dependabot-cli` (or fix the update script, which might be too much work).

Reviewed-by: NickCao <NickCao@users.noreply.github.com>
