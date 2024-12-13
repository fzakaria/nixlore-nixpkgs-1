From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPluginsUpdater: run using @r-ryantm
Date: Fri, 13 Dec 2024 23:20:18 +0000
Message-ID: <364758.c2542537142@nixpkgs.nixlore.dev>
In-Reply-To: <364758@nixpkgs.nixlore.dev>
References: <364758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364758#issuecomment-2542537142
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  r-ryantm doesn't open a PR if it triggers more than 100 rebuilds.

This only applies to `buildPythonPackages`. The only other rebuild condition is if a PR causes > 500 rebuilds on x86_64-linux it will open the PR on staging instead of master.
