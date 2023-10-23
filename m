From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qutebrowser
Date: Mon, 23 Oct 2023 04:01:33 +0000
Message-ID: <262807.c1774394549@nixpkgs.nixlore.dev>
In-Reply-To: <262807@nixpkgs.nixlore.dev>
References: <262807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262807#issuecomment-1774394549
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from a brief examination it looks like the stem library is not available for python 3.11. No experience with this package but it looks like it is for a userscript. I see @dotlambda has already opened a PR to fix it, but according to the libraries own website, it is no longer maintained, so perhaps we should consider just removing it? I'm not sure which script even uses it.
