From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.aplpy
Date: Tue, 23 Jul 2024 12:29:11 +0000
Message-ID: <328622.c2245123328@nixpkgs.nixlore.dev>
In-Reply-To: <328622@nixpkgs.nixlore.dev>
References: <328622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328622#issuecomment-2245123328
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was marked broken in:
https://github.com/NixOS/nixpkgs/pull/327444

Poking around upstream, to fix build it needs another 2 patches from unmerged PRs.
PR with fix: #329394
