From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb-7_0: init at 7.0.14
Date: Mon, 19 Aug 2024 13:18:44 +0000
Message-ID: <335665.c2296560887@nixpkgs.nixlore.dev>
In-Reply-To: <335665@nixpkgs.nixlore.dev>
References: <335665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335665#issuecomment-2296560887
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we temporarily disable the licence so we can see how it builds on all the platforms? Once we see it, we can put it back as it was.

Please don’t do this; we shouldn’t try to circumvent ofborg’s policy, especially for things with legal implications. If we want it to test `unfreeRedistributable` packages we should change that in ofborg.
