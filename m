From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/services/deskflow
Date: Tue, 30 Sep 2025 23:20:48 +0000
Message-ID: <413345.c3354095529@nixpkgs.nixlore.dev>
In-Reply-To: <413345@nixpkgs.nixlore.dev>
References: <413345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413345#issuecomment-3354095529
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this can still be implemented with things like `lib.optionalString`s. 

Let's keep it open until CLI args are fixed, and QSettings is implemented. It might be better to re-assess viability then.
