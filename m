From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] resumed: update to 6.0.0, add update script, fix "---version" and add version test, use finalAttrs
Date: Wed, 16 Jul 2025 14:11:59 +0000
Message-ID: <425386.c3078798150@nixpkgs.nixlore.dev>
In-Reply-To: <425386@nixpkgs.nixlore.dev>
References: <425386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425386#issuecomment-3078798150
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to provide a template for the html and pdf generation using a `file://` url. The templates are loaded using a dynamic import and file urls are supported.

Html generation works but pdf generation fails:

> Error: Could not import puppeteer package. Is it installed?

Looking into it, marked the PR as draft until then.
