From: "naufik" <naufik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: DSPy (language model framework)
Date: Tue, 23 Jul 2024 12:22:58 +0000
Message-ID: <323924.c2245111918@nixpkgs.nixlore.dev>
In-Reply-To: <323924@nixpkgs.nixlore.dev>
References: <323924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323924#issuecomment-2245111918
X-GitHub-Login: naufik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @ethanniser, Is the file above the only one you have? Do you have error messages when trying to build the above?

I found your issue while looking for `marqo` in nixpkgs. It does look like some of the dependencies incl.  `marqo` are not yet available on Nixpkgs.

I'm trying to get a local derivation up and working for that. And given that I'll eventually have to use `dspy` as well, I might try to package the dependencies while we wait for your upstream issue to be fixed -- hopefully then we'd be able to have play with the `dspy` repo with `nix develop`
