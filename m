From: "atagen" <atagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Thu, 29 Feb 2024 11:32:40 +0000
Message-ID: <286522.c1970942113@nixpkgs.nixlore.dev>
In-Reply-To: <286522@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#issuecomment-1970942113
X-GitHub-Login: atagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now when I try to change window decorations on plasma 6, plasma-settings does a coredump :(

I am getting similar behaviour, however the crash occurs whenever the Breeze decoration is moused over or interacted with in any way.
To be clear, I can successfully change between non-Breeze decorations I already had. No crashes observed in any other theming panes.
There are also two entries for Breeze, one with no preview - perhaps this involves some Plasma 5 leftovers?

probably not of great concern, but I'm additionally having a weird time getting KWin scripts installed via Nix to show up in their respective config pane (plasma5Packages.polonium in particular, though I'm overriding src to use their Plasma 6 branch).

btw, thanks for bringing Plasma 6 over so quickly K900 and collaborators, working fantastically well in general.
