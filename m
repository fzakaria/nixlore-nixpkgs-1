From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fetchurl: remove most mirrors
Date: Tue, 20 May 2025 18:12:15 +0000
Message-ID: <409110.c2895387411@nixpkgs.nixlore.dev>
In-Reply-To: <409110@nixpkgs.nixlore.dev>
References: <409110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409110#issuecomment-2895387411
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it's not achievable as of now with the way `fetchurl` works but in theory, if mirrors of any kind will be kept in the long term, it's maybe best to make sure there's always the "official canonical" repo listed first and then make sure that when it's the first fetch make sure we are _actually_ fetching from official sources. But then again, github/gitlab/sr.ht is probably a better place to fetch from anyways.

Edit: maybe something simpler like `WARNING: not fetching from first mirror in list` could go a long way for nixpkgs contribs?
