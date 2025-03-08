From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] macos-instantview: init
Date: Sat, 08 Mar 2025 23:20:46 +0000
Message-ID: <388312.c2708532211@nixpkgs.nixlore.dev>
In-Reply-To: <388312@nixpkgs.nixlore.dev>
References: <388312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388312#issuecomment-2708532211
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happy to help! 

If you are on the "simplify install" commit, use `git rebase -i head~3` and mark the "simplify install" commit as "fixup"  instead of "pick". 

Then check your work with "git log" and, if it looks good, "git push --force-with-lease"

Let me know if you need anything else.

P.S. "squash" and "fixup" do the same thing except "fixup" uses the older commit message while "squash" puts the two commit messages together.
