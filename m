From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] html2text, wavpack, pinentry_mac, dosfstools: fix build with gettext 0.24.1+
Date: Wed, 25 Jun 2025 11:25:03 +0000
Message-ID: <419316.c3004419920@nixpkgs.nixlore.dev>
In-Reply-To: <419316@nixpkgs.nixlore.dev>
References: <419316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419316#issuecomment-3004419920
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd very much like to (and that's why I skipped `libmtp` and `xdg-user-dirs` which have upstream(ing) fixes, see https://github.com/NixOS/nixpkgs/pull/405793#issuecomment-2999227338).

But I still feel that such a hammer is necessary for now, as I'm not at all sure how many packages could be broken by the gettext bump (given that we've already identified six, and the staging-next iteration hasn't even begun)...
