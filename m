From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {mcrypt,libmcrypt}: fix build on darwin
Date: Sat, 25 Nov 2023 19:34:57 +0000
Message-ID: <269600.c1826405397@nixpkgs.nixlore.dev>
In-Reply-To: <269600@nixpkgs.nixlore.dev>
References: <269600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269600#issuecomment-1826405397
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sikmir Thanks for the review, though those two packages were already broken. I don't think this PR be fixing downstream consumers should it?

Maybe just `mcrypt` since it's at least closely related.
