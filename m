From: "nbCloud91" <nbCloud91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recoll: 1.37.5 -> 1.39.1
Date: Wed, 31 Jul 2024 05:44:26 +0000
Message-ID: <323527.c2259716614@nixpkgs.nixlore.dev>
In-Reply-To: <323527@nixpkgs.nixlore.dev>
References: <323527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323527#issuecomment-2259716614
X-GitHub-Login: nbCloud91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest is version 1.39.3 now with some bug fixes.

> 1.39.3
> * Fix document modification dates set by handlers being sometimes ignored.
> * GUI: filter some garbage values from the MIME list in adv. search.
> * GUI: fix setting the restrict file types checkbox from saved search.
> * Fix groff option (-man → -mandoc) for indexing man pages.
> * Fix testing lyx version
> * Fix gnumeric indexing (bad order of templates in xsl sheet).
> * Fix syntax warnings in powerpoint Python handler.
> * Update simdutf version to 5.3.0. The previous one crashed on some cpus.
> * Fix meson build ordering issues (trying GUI build before lib done).
