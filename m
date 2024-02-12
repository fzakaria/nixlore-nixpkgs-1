From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glauth: 2.3.0 -> 2.3.1
Date: Mon, 12 Feb 2024 09:29:54 +0000
Message-ID: <288194.c1938310159@nixpkgs.nixlore.dev>
In-Reply-To: <288194@nixpkgs.nixlore.dev>
References: <288194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288194#issuecomment-1938310159
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM.

Result of `nixpkgs-review pr 288194` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- glauth

> I think we can simplify the expression a tiny bit thanks to [glauth/glauth@24455e3](https://github.com/glauth/glauth/commit/24455e39889716ce7ae1e7e8a7dacfa7d4c96080).

@bjornfor Yep, just tried it out. I've already prepared a branch (https://github.com/christoph-heiss/nixpkgs/tree/glauth/drop-excludedpackages) and create the PR once this is merged.
