From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacsPackages: clean the bulk-updating scripts
Date: Fri, 07 Mar 2025 01:47:34 +0000
Message-ID: <351056.rc1984283400@nixpkgs.nixlore.dev>
In-Reply-To: <351056.rc1978509801@nixpkgs.nixlore.dev>
References: <351056@nixpkgs.nixlore.dev> <351056.rc1978509801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351056#discussion_r1984283400
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/elisp-archives-table.json b/pkgs/applications/editors/emacs/elisp-packages/elisp-archives-table.json

Maybe we should replace these bash scripts with a better language.  To be honest, I am not a bash expert and the amount of bash makes me uncomfortable.  But I am also fine with merging these bash scripts.
