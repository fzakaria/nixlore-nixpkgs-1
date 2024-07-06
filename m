From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs 29.4 security fix release
Date: Sat, 06 Jul 2024 21:00:07 +0000
Message-ID: <323754.c2211966570@nixpkgs.nixlore.dev>
In-Reply-To: <323754@nixpkgs.nixlore.dev>
References: <323754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323754#issuecomment-2211966570
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, the security patch was also backported to Emacs 28 and the ELPA version of org-mode in #321871, and that PR propagated much faster since it targeted the `master` branch instead of the `staging` branch. (I guess the 29.3 -> 29.4 PR targeted `staging` because bumping Emacs 29 triggers more rebuilds than patching Emacs 28 or ELPA org-mode does.)
