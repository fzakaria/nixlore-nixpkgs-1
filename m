From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/README.md: classify and add rules to the naming convention
Date: Wed, 11 Sep 2024 15:50:25 +0000
Message-ID: <340452.c2344046226@nixpkgs.nixlore.dev>
In-Reply-To: <340452@nixpkgs.nixlore.dev>
References: <340452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340452#issuecomment-2344046226
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I had in mind. IMO it's logically better, but conventions goes to bottom and I'm afraid less people would carefully read it (there's side pane on GitHub tho). I didn't modify most of texts here, just rearranging it, so the wording problem should be omitted. Only this is newly added:

> The `pkg-name` _shall_ be the top-level attribute name used for the package, such as `python3Packages.setuptools-rust`, `nixVersions.nix_2_24` and `alpaca`. This is to trigger ofborg build on the package added or modified.

I have to go to sleep now. It would be helpful if you can express a brief opinion on this. Thanks!
