From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [24.11] pyfa: 2.60.2 -> 2.61.3
Date: Sat, 22 Feb 2025 03:37:54 +0000
Message-ID: <383826.c2675985978@nixpkgs.nixlore.dev>
In-Reply-To: <383826@nixpkgs.nixlore.dev>
References: <383826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383826#issuecomment-2675985978
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siphc Thanks for making this PR. Im unsure if i actually have perms to add the label to trigger an automatic backport, the Github UI suggests i do, but im not willing to test it and end up with a duplicate PR. So next time you have something like this, you can save yourself some time and just request someone who is a maintainer of the package does an automatic backport, for me and the others who are maintainers its as easy as adding a PR Label to the initial PR.

That said, i ran this to test, and it fails because you didnt include the commit that adds @paschoal as a maintainer to the maintainer.nix file. It is this commit: https://github.com/NixOS/nixpkgs/commit/ca3f599cc0483bf5ffa79fea371cc429856052fb
Please add this commit as well, before the other two, repush the commits to the branch, and after that the Eval should work nicely and we can actually run and test the software itself.

And thanks again for taking the time and effort to make a PR!
