From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_12: remove
Date: Sat, 02 Nov 2024 16:10:38 +0000
Message-ID: <353158.c2453034254@nixpkgs.nixlore.dev>
In-Reply-To: <353158@nixpkgs.nixlore.dev>
References: <353158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353158#issuecomment-2453034254
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I feel like our freeze policy is very vibes‐based and not as written down as it could be. I think the spirit is “do things that will decrease the risk of the release rather than increase it”, which welcomes dropping insecure packages we can’t support and rejects making a backwards‐incompatible update to a package used throughout the tree, but in practice we don’t seem to have much unambiguous text about the exact expectations and where we do it doesn’t always align with accepted norms. (Just a general remark.)
