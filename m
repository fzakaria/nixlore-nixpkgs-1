From: "petertriho" <petertriho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fish-lsp: 1.0.7 -> 1.0.8
Date: Sat, 27 Jul 2024 12:28:31 +0000
Message-ID: <330320.c2254136160@nixpkgs.nixlore.dev>
In-Reply-To: <330320@nixpkgs.nixlore.dev>
References: <330320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330320#issuecomment-2254136160
X-GitHub-Login: petertriho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closed because I can't get the ofborg to pass. Seems like the recommended way is to use mkDerivation + yarnConfigHook/yarnBuildHook so I'll open a new PR with those changes.
