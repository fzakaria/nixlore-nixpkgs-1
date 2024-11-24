From: "idlip" <idlip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.textblob: add reason for disabled checks
Date: Sun, 24 Nov 2024 12:09:01 +0000
Message-ID: <358687.c2495967566@nixpkgs.nixlore.dev>
In-Reply-To: <358687@nixpkgs.nixlore.dev>
References: <358687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358687#issuecomment-2495967566
X-GitHub-Login: idlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ohho, this is a stopper. It is not building due to nltk version.

You get `wordnet not found`
` Attempted to load corpora/wordnet`

Upstream issues: https://github.com/sloria/TextBlob/issues/474
https://github.com/sloria/TextBlob/issues/473
