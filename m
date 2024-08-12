From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgit2: introduce libgit2_1_8 attribute and init at 1.8.1; cargo-generate: 0.21.1 -> 0.21.3
Date: Mon, 12 Aug 2024 21:12:21 +0000
Message-ID: <333660.c2284915700@nixpkgs.nixlore.dev>
In-Reply-To: <333660@nixpkgs.nixlore.dev>
References: <333660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333660#issuecomment-2284915700
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m hopeful we can avoid reintroducing 1.7. Hydra would be a big blocker there, but the failure looks like it might be general flakiness or otherwise unrelated to libgit2. Jujutsu would hurt me personally, but is already being worked on upstream. If you wanted to look at any regressions in particular, I’d suggest `python3Packages.pygit` and `libgit2-glib` as the most important potential blockers. Hopefully there are upstream updates or patches we can use to get those working. Let me know if I can be of any help if you wanted to chase those up, and thank you for offering!
