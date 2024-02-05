From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onlyoffice-bin_latest: 7.5.1 -> 8.0.0
Date: Mon, 05 Feb 2024 21:42:15 +0000
Message-ID: <285888.c1928145926@nixpkgs.nixlore.dev>
In-Reply-To: <285888@nixpkgs.nixlore.dev>
References: <285888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285888#issuecomment-1928145926
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I was under the impression they were there for r-ryantm, not for the maintainers. They do still work, but looks like I broke `_latest`'s when updating to 7.4 because I put the `passthru` in the wrong spot. Have fixed that now.

I'm learning in this PR :laughing:
