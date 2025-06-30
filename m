From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README.md: discourage overrideAttrs within Nixpkgs
Date: Mon, 30 Jun 2025 21:00:00 +0000
Message-ID: <421201.c3020700609@nixpkgs.nixlore.dev>
In-Reply-To: <421201@nixpkgs.nixlore.dev>
References: <421201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421201#issuecomment-3020700609
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also think it's a problem when you outlaw/discourage something that's so heavily used across nixpkgs, including by what I'd call "exemplar" packages. What are we then saying to people who are trying to learn from other, well regarded, packages? "We wouldn't accept this today"? Well then we wouldn't be accepting some of our core packages like LLVM either. Does the alternative we're proposing to people *actually* lead to a better situation, if it's even a sufficient replacement? If not, we're just leaving people in limbo.
