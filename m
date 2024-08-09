From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prusa-slicer: 2.7.4 -> 2.8.0
Date: Fri, 09 Aug 2024 14:44:47 +0000
Message-ID: <325590.c2278115858@nixpkgs.nixlore.dev>
In-Reply-To: <325590@nixpkgs.nixlore.dev>
References: <325590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325590#issuecomment-2278115858
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then `git fetch upstream` followed by `git rebase -i upstream/master`, apply your second commit as a fixup, then `git push -f`.
