From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "emacs: set 29 as default version and remove 28"
Date: Fri, 08 Dec 2023 01:47:40 +0000
Message-ID: <272785.c1846430337@nixpkgs.nixlore.dev>
In-Reply-To: <272785@nixpkgs.nixlore.dev>
References: <272785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272785#issuecomment-1846430337
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is mostly about the number of rebuilds this causes, not about it needing anything that is on staging.

If the rebuilds of its reverse dependencies are so cheap, why not make them `preferLocalBuild`?
