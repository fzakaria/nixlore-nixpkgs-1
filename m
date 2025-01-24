From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: add Darwin support, bump to 0.45.8
Date: Fri, 24 Jan 2025 13:10:56 +0000
Message-ID: <374944.c2612498547@nixpkgs.nixlore.dev>
In-Reply-To: <374944@nixpkgs.nixlore.dev>
References: <374944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374944#issuecomment-2612498547
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since upstream's API provides a source hash, it might be nicer to update based on those:
- it's easier to check that the version in nixpkgs is the one released by upstream ;
- the update itself would be much quicker as it doesn't require downloading all the files.

I can have a go at rewriting the update script, if you'd like.
