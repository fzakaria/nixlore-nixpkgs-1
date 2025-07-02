From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shotcut: 25.01 -> 25.08, mlt: 7.30 -> 7.32, fix mlt-qt6 in shotcut
Date: Wed, 02 Jul 2025 15:28:56 +0000
Message-ID: <421788.c3028308157@nixpkgs.nixlore.dev>
In-Reply-To: <421788@nixpkgs.nixlore.dev>
References: <421788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421788#issuecomment-3028308157
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last mlt bump was reverted because of #411302, would you please check if the problem persists? If so, we probably can't backport this PR.
