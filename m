From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cadical: enable version 2.0.0 and use it in cvc5
Date: Wed, 23 Oct 2024 03:40:48 +0000
Message-ID: <350400.c2430794413@nixpkgs.nixlore.dev>
In-Reply-To: <350400@nixpkgs.nixlore.dev>
References: <350400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350400#issuecomment-2430794413
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the suggestion. That could work too. Some (minor) advantages of the current PR:
- cadical 2.0.0 is easy to access for other users (beyond cvc5 in nixpkgs)
- the derivation hashes are exactly the same as before (no rebuild of cvc5)
- change is small (by working only from cvc5, one would need to at least repeat the whole `src` attribute from cadical)
