From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cachix: 1.7 -> 1.7.3
Date: Sun, 19 May 2024 12:12:55 +0000
Message-ID: <312433.c2119214471@nixpkgs.nixlore.dev>
In-Reply-To: <312433@nixpkgs.nixlore.dev>
References: <312433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312433#issuecomment-2119214471
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually agent 0.10.2 should also build with cachix 1.7.3, but 0.10.3 and its deps have stability improvements.
Should we update those now? `haskell-updates` is about 4 days young, so I don't suppose we want to wait for that.
