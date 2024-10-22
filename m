From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.importCargoLock: allow duplicated packages with git.
Date: Tue, 22 Oct 2024 18:44:59 +0000
Message-ID: <282798.c2429997816@nixpkgs.nixlore.dev>
In-Reply-To: <282798@nixpkgs.nixlore.dev>
References: <282798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282798#issuecomment-2429997816
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering TODO positively, the following work is required.
1, Generate vendor files using the cargo with the patch.
2, Generate vendor files with replace-workspace-values.py.
3, Compare the vendor files of 1 and 2 to confirm the difference and modify replace-workspace-values.py
