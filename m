From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: Setup register refuses to install a library that includes a plugin in its cabal files' ghc-options
Date: Thu, 12 Sep 2024 12:36:33 +0000
Message-ID: <341196.c2346167634@nixpkgs.nixlore.dev>
In-Reply-To: <341196@nixpkgs.nixlore.dev>
References: <341196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341196#issuecomment-2346167634
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MangoIV I don’t understand why you are pressing this point. This is a complicated issue and no one has made an executive decision about whether we skip 9.8 because of this. Generally switching ghcs is a lot of work. When we are at that point we will try it out and determine feasibility based on factors like how many packages it breaks. But this issue doesn’t sound like we can’t find a work around, does it?
