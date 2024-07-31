From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zap: changed to unix platform
Date: Wed, 31 Jul 2024 12:43:53 +0000
Message-ID: <310201.r2210019705@nixpkgs.nixlore.dev>
In-Reply-To: <310201@nixpkgs.nixlore.dev>
References: <310201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310201#pullrequestreview-2210019705
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for this, @augustomelo, apart from Linux specific modernisation comments, I think reworking the `sources` and how `src` is set from it, makes this package easier to maintain in the future. What do you think?
