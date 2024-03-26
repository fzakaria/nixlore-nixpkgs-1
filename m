From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itsycal: init at 0.15.3
Date: Tue, 26 Mar 2024 23:27:47 +0000
Message-ID: <299294.c2021634964@nixpkgs.nixlore.dev>
In-Reply-To: <299294@nixpkgs.nixlore.dev>
References: <299294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299294#issuecomment-2021634964
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sounds good, let's keep it as is.

I'm not sure what you mean here? Do you want me to move over to `pkgs/by-name` OR stay in `os-specific/darwin` and remove the entry from `all-packages.nix`?

> Btw, seems like the package introduced in #299032 doesn't have an entry in `all-packages.nix`? Also, it's using `fetchurl`.

That's what I was saying, because if it had an entry, then it would have to be moved to `pkgs/by-name`.

I see some other packages like `raycast` for example, which is in `os-specific/darwin/` that is also in the `all-packages.nix`
