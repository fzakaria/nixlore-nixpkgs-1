From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hopengpg-tools: Unmark broken
Date: Tue, 19 Dec 2023 21:43:14 +0000
Message-ID: <275414.c1863513732@nixpkgs.nixlore.dev>
In-Reply-To: <275414@nixpkgs.nixlore.dev>
References: <275414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275414#issuecomment-1863513732
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, boy. My system is also on flakes. That’s not the issue. The problem is that you have an incompatible locale setup.
That’s annoying and our script should be more robust, but I currently don’t know how to fix it.
You may just remove the entry from the broken.yaml and I can run the script for you after merging the PR.
