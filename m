From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add concatMapAttrsToList
Date: Fri, 03 Jan 2025 23:11:11 +0000
Message-ID: <369146.r2529814040@nixpkgs.nixlore.dev>
In-Reply-To: <369146@nixpkgs.nixlore.dev>
References: <369146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369146#pullrequestreview-2529814040
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this is, I think, `f: attrs: concatLists (attrValues (mapAttrs f attrs))`?

Should we be aiming for giving a name to all combinations of `builtins` primitives like this below some size? If not, what's the argument for why this combination gets special treatment? (I'm not presupposing that there isn't one; I'd just like to understand what you have in mind.)
