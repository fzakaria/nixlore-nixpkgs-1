From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Move `lib` to a separate repository
Date: Thu, 13 Feb 2025 22:20:56 +0000
Message-ID: <381862.c2657831643@nixpkgs.nixlore.dev>
In-Reply-To: <381862@nixpkgs.nixlore.dev>
References: <381862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381862#issuecomment-2657831643
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Splitting lib into its own repo just makes sense to me. It is independent from the rest of Nixpkgs, barely any PRs touch both (as far as I've observed) and tracking lib changes in the main repo feels counterproductive. I think this move would make iteration of nixpkgs.lib cleaner, CI faster, and dependencies more stable. Plus, it makes consuming *just* the lib cheaper!

+1 for standalone lib!
