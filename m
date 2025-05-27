From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gssp-recoll: init at 1.1.3
Date: Tue, 27 May 2025 15:48:55 +0000
Message-ID: <411382.r2871611450@nixpkgs.nixlore.dev>
In-Reply-To: <411382@nixpkgs.nixlore.dev>
References: <411382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411382#pullrequestreview-2871611450
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welcome to nixpkgs!

I have a suggestion regarding the import (`lib` instead of `pkgs`), a stylistic nit regarding `with lib;`, which is often recommended, but not required. And perhaps copy-paste mistakes regarding the URLs.

Regarding the commit history: While still working it is totally fine to add commits. However, in the end, this PR should consist of only two commits: One adding you as a maintainer and one for the new derivation. `git rebase -i` is your friend here.

Feel free to reach out if anything is unclear.
