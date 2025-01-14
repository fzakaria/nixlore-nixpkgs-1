From: "Parth" <Parth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] lockbook-desktop: 0.9.15 -> 0.9.16
Date: Tue, 14 Jan 2025 19:44:34 +0000
Message-ID: <373822.c2590966504@nixpkgs.nixlore.dev>
In-Reply-To: <373822@nixpkgs.nixlore.dev>
References: <373822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373822#issuecomment-2590966504
X-GitHub-Login: Parth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Open to advice on what I should be testing generally. Here is what's on my mind:
- on lockbook's end we QA'd this release pretty thoroughly, but I imagine you're saying something nix specific may have broken? 
- I figured if it's some category of defect in our nix expression CI will catch the build breakage
- If something is wrong in a dependency then that dependency, once fixed, would trigger a rebuild of our package.

We also release fairly often. But open to advice and updating my models generally.

Also wouldn't mind feedback on what the most nix-friendly way to delivery small updates often to our community is. I waited about 6 hours for @r-ryantm pickup our changes, but figured a pr like this may be faster. But I don't want to increase load on nix committers, and I'm not sure it actually is faster. So open to advice on that front as well.
