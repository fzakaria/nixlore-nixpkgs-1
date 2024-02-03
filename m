From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfmixtool: fix build
Date: Sat, 03 Feb 2024 07:39:53 +0000
Message-ID: <285893.r1860918991@nixpkgs.nixlore.dev>
In-Reply-To: <285893@nixpkgs.nixlore.dev>
References: <285893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285893#pullrequestreview-1860918991
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> Should we add pdfmixtool to imagemagick's passthru.tests?

Why? 
If substantial changes are made to `imagemagick` which cause a failure to `pdfmixtool`'s test, this should be detected by `nixpkgs-review`, right?

Reviewed-by: gador <gador@users.noreply.github.com>
