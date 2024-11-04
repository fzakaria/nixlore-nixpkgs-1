From: "tylerjl" <tylerjl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.org-xlatex: fix xwidgets dependency
Date: Mon, 04 Nov 2024 23:21:51 +0000
Message-ID: <353716.c2455900479@nixpkgs.nixlore.dev>
In-Reply-To: <353716@nixpkgs.nixlore.dev>
References: <353716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353716#issuecomment-2455900479
X-GitHub-Login: tylerjl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jian-lin thank you, I appreciate taking the time to explain how it works. Would you be open to a PR that makes a change like "if `pkgs.emacs` has `"--without-xwidgets"` in `configurationFlags`, then `markBroken org-xlatex`?" My intent is to help with the broken packages noise but if that doesn't help then I can just skip it.
