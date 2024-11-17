From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuzzel: support building with librsvg backend
Date: Sun, 17 Nov 2024 06:58:56 +0000
Message-ID: <356621.r2440867480@nixpkgs.nixlore.dev>
In-Reply-To: <356621@nixpkgs.nixlore.dev>
References: <356621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356621#pullrequestreview-2440867480
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. We may want to look into making this backwards compatible with the previous override if backporting to 24.11, though -- it could be done pretty easily  with something like `svgBackend ? if svgSupport then "nanosvg" else "none”`

Reviewed-by: getchoo <getchoo@users.noreply.github.com>
