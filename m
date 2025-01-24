From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: add Darwin support, bump to 0.45.8
Date: Fri, 24 Jan 2025 16:15:31 +0000
Message-ID: <374944.c2612901124@nixpkgs.nixlore.dev>
In-Reply-To: <374944@nixpkgs.nixlore.dev>
References: <374944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374944#issuecomment-2612901124
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since upstream's API provides a source hash, it might be nicer to update based on those:
> 
> * it's easier to check that the version in nixpkgs is the one released by upstream ;
> * the update itself would be much quicker as it doesn't require downloading all the files.
> 
> I can have a go at rewriting the update script, if you'd like.

That's an excellent idea. I'd prefer we get this merged as it stands (since we know it works); the update changes could come as a follow-on PR. (The big question is are their source hashes the same as the SRI-hash used by Nix?)
