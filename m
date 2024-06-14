From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: 4.4.6 -> 5.0.9
Date: Fri, 14 Jun 2024 11:26:32 +0000
Message-ID: <303930.c2167821194@nixpkgs.nixlore.dev>
In-Reply-To: <303930@nixpkgs.nixlore.dev>
References: <303930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303930#issuecomment-2167821194
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hxtmdev 

> This PR adds some type hints in the patches where there were none before

This is just the code updated from upstream (the surrounding code in the patches needed to be updated otherwise they couldn't be applied due to conflicts). The actual content of the patches (i.e. modifications in them) didn't change. It's hard to read a diff of a diff so it's confusing indeed.

I basically just applied the old patches, fixed the conflicts and ran `git diff`.
