From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [25.05] pnpm.fetchDeps: ensure consistent permissions, add versioning
Date: Tue, 22 Jul 2025 23:33:04 +0000
Message-ID: <425419.r3045143508@nixpkgs.nixlore.dev>
In-Reply-To: <425419@nixpkgs.nixlore.dev>
References: <425419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425419#pullrequestreview-3045143508
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Other than missing some packages, looks good!

Please check these files:
- by-name/cl/clash-verge-rev/webui.nix
- by-name/co/codex/package.nix
- by-name/ov/overlayed/webui.nix

To search for these packages I used `rg 'fetcherVersion' $(rg 'pnpm.*fetchDeps' -l) --files-without-match`
