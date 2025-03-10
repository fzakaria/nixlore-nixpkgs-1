From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make nix.settings.system-features default mergeable again
Date: Mon, 10 Mar 2025 12:10:48 +0000
Message-ID: <383052.c2710375322@nixpkgs.nixlore.dev>
In-Reply-To: <383052@nixpkgs.nixlore.dev>
References: <383052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383052#issuecomment-2710375322
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > All this seems to be a workaround because of limitations with lists. There should probably be an attrset of features, with enable/disable flags for each.
> 
> Feels like this should be a different pull request. It would also need to handle lists as well for backwards compatibility.

Also unsure if the freeform type of nixos actually let's us do this easily.
