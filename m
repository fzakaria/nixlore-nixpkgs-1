From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-interactive-rebase-tool: fix build with rust 1.77
Date: Sun, 21 Apr 2024 17:40:25 +0000
Message-ID: <305569.c2068145032@nixpkgs.nixlore.dev>
In-Reply-To: <305569@nixpkgs.nixlore.dev>
References: <305569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305569#issuecomment-2068145032
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No but upstream moved the lints to Cargo.toml and downgraded them to warnings https://github.com/MitMaro/git-interactive-rebase-tool/issues/906#issuecomment-2024959868
