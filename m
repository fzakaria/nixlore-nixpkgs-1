From: "hyperparabolic" <hyperparabolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regreet - use lib.mkDefault for GTK theme options
Date: Wed, 21 Aug 2024 04:01:40 +0000
Message-ID: <335889.c2300707809@nixpkgs.nixlore.dev>
In-Reply-To: <335889@nixpkgs.nixlore.dev>
References: <335889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335889#issuecomment-2300707809
X-GitHub-Login: hyperparabolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that what you did is a great improvement. It avoids having to check the regreet documentation, and I really appreciate that.

It's also a breaking change to at least  [~100 pre-existing public nix configs](https://github.com/search?q=regreet+%22GTK+%3D+%7B%22&type=code&p=5) when backwards compatibility can be easily offered.
