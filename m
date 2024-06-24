From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimUtils: also move queries
Date: Mon, 24 Jun 2024 14:39:41 +0000
Message-ID: <321550.c2186742257@nixpkgs.nixlore.dev>
In-Reply-To: <321550@nixpkgs.nixlore.dev>
References: <321550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321550#issuecomment-2186742257
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can also just check if they’re already present and if they are, just don’t move something there, assuming that the author knew what they were doing. 

I.e. We don’t have to fail when they already exist.
