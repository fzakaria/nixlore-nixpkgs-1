From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nerdfonts
Date: Sun, 11 Feb 2024 20:54:51 +0000
Message-ID: <288074.c1937866831@nixpkgs.nixlore.dev>
In-Reply-To: <288074@nixpkgs.nixlore.dev>
References: <288074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288074#issuecomment-1937866831
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that the error persists on the latest commit hash, 941bed4. In all seriousness, however, I think that the error is really specific to my system.

Executing nix log in turn does nothing, so I doubt I could gather much information. If I had to guess, I'd say it's most probably caused by a memory issue with my computer.

That being the case, I'll close this issue.
