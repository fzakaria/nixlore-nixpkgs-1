From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prayer: use html-tidy 5.6
Date: Thu, 09 Nov 2023 18:24:35 +0000
Message-ID: <266129.r1723193346@nixpkgs.nixlore.dev>
In-Reply-To: <266129@nixpkgs.nixlore.dev>
References: <266129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266129#pullrequestreview-1723193346
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does unbreak https://hydra.nixos.org/build/239231197, but when I test it I only get an empty page in response. I can't see any issues in the strace however and it does reply with a http 200 success, so it may be a user error on my part.

It seems the homepage is dead, and there are a bunch of assets marked executable. Fixing this is not a blocker IMO.
