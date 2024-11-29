From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.importCargoLock: allow duplicated packages with git.
Date: Fri, 29 Nov 2024 10:12:17 +0000
Message-ID: <282798.c2507490422@nixpkgs.nixlore.dev>
In-Reply-To: <282798@nixpkgs.nixlore.dev>
References: <282798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282798#issuecomment-2507490422
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Considering TODO positively, the following work is required.
> 1, Generate vendor files using the cargo with the patch.

https://gist.github.com/junjihashimoto/b9fa01ba5983e98a1e21322eca541752

> 2, Generate vendor files with replace-workspace-values.py.

The import-cargo-vendor generated as follows:
https://gist.github.com/junjihashimoto/e1d15949cdc733a18e8882cb3282bac5

The updated import-cargo-vendor generates as follows:
https://gist.github.com/junjihashimoto/d1334b33230364513a39667503d24e73

> 3, Compare the vendor files of 1 and 2 to confirm the difference and modify replace-workspace-values.py

After comparing them, add the subdirectory of 'registry'.
