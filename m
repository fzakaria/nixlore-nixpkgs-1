From: "rszyma" <rszyma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: symlinkJoin: regression - no longer works with lib.sources.sourceFilesBySuffices
Date: Sat, 19 Apr 2025 20:38:26 +0000
Message-ID: <398476.c2816858627@nixpkgs.nixlore.dev>
In-Reply-To: <398476@nixpkgs.nixlore.dev>
References: <398476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398476#issuecomment-2816858627
X-GitHub-Login: rszyma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the explanation and help. I totally missed that `symlinkJoin` is reduntant there (my actual usage case was pretty similar). It's probably a niche usage, I wouldn't be suprised if it was just me who hit it.

As you mentioned the new impl accepts only a list, which I think is what `paths` should only accept in the first place. I'd say let's simply consider this a breaking fix and close this without further action.
