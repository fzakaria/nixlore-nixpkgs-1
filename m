From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: Don't use package-qualified and non-package-qualified grep
Date: Wed, 19 Jun 2024 13:18:31 +0000
Message-ID: <320148.c2178702840@nixpkgs.nixlore.dev>
In-Reply-To: <320148@nixpkgs.nixlore.dev>
References: <320148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320148#issuecomment-2178702840
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean in the end that will likely also trigger another rebuild (unless we are careful with the timing) only advantage is it doesn’t happen on our branch. So I suggest we just wait for the merge impending merge and then merge it here.
