From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: add Darwin support, bump to 0.45.8
Date: Mon, 03 Feb 2025 02:26:47 +0000
Message-ID: <374944.c2629753939@nixpkgs.nixlore.dev>
In-Reply-To: <374944@nixpkgs.nixlore.dev>
References: <374944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374944#issuecomment-2629753939
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @GaetanLepage Could I get a review and merge here? Please?
> 
> This is quite a (too) big commit... Usually, it's preferred to change `meta.maintainers` in dedicated commits.

I had it in smaller, easier to understand pieces (the main package and a derivation each for linux and darwin) but reviewers wanted them merged. 

I can break out the maintainers commit if you like. 

EDIT: *sigh* Fine, I'll close this commit with one where you can see the changes in a series of commits.
