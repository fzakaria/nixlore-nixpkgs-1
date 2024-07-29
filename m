From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloudPackages: Update packages and add the new packages as well
Date: Mon, 29 Jul 2024 09:07:05 +0000
Message-ID: <328924.c2255397695@nixpkgs.nixlore.dev>
In-Reply-To: <328924@nixpkgs.nixlore.dev>
References: <328924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328924#issuecomment-2255397695
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess that decision to replace the fetcher can be made later

I disagree.

In fact, this decision seems fairly trivial to me: we'll need to find out how the hash mismatch that triggered this decision was caused. If it was people force-pushing tags, then there was nothing, nc4nix could've done to prevent this and thus we can just revert the previous commit which seems like way less implementation & review work than fixing the issues associated with the current approach.

I _may_ be able to take a look today.
