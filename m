From: "notpeter" <notpeter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.148.1 -> 0.149.3
Date: Thu, 22 Aug 2024 14:33:35 +0000
Message-ID: <336135.c2304830614@nixpkgs.nixlore.dev>
In-Reply-To: <336135@nixpkgs.nixlore.dev>
References: <336135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336135#issuecomment-2304830614
X-GitHub-Login: notpeter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage Can you add the [backport release-24.05](https://github.com/NixOS/nixpkgs/labels/backport%20release-24.05) label to this PR (and PR's going forward) to get this into the `24.05` channel? 

The current release in `24.05` is an abandoned pre-release prior to the Zed Linux launch.  This build is outdated and broken and entirely unsuitable for continued distribution.

Vscode receives this treatment where [vscode in unstable](https://search.nixos.org/packages?channel=unstable&show=vscode&from=0&size=50&sort=relevance&type=packages&query=vscode) and [vscode in 24.05](https://search.nixos.org/packages?channel=24.05&show=vscode&from=0&size=50&sort=relevance&type=packages&query=vscode) are identical up-to-date versions (1.92.0 is the newest major version from July 2024).  I believe Zed should be maintained similarly.
