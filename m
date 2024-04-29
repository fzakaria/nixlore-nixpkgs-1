From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bob: fix vulnerable dependencies
Date: Mon, 29 Apr 2024 06:47:48 +0000
Message-ID: <307213.c2081995668@nixpkgs.nixlore.dev>
In-Reply-To: <307213@nixpkgs.nixlore.dev>
References: <307213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307213#issuecomment-2081995668
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cannot we use the PR you made upstream instead of marking it with `knownVulnerabilities`?
> 
> From the quick glance it does not seem to contains major upgrades so it should be safe.

Yah, patch didn't apply, needed to backport it. Not sure how to handle these findings in general, I have a ton more laying around.
