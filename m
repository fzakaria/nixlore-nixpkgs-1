From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: --add-flags arguments now properly escaped
Date: Fri, 11 Apr 2025 03:02:18 +0000
Message-ID: <397604.r2759034422@nixpkgs.nixlore.dev>
In-Reply-To: <397604@nixpkgs.nixlore.dev>
References: <397604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397604#pullrequestreview-2759034422
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~This must be marked as a draft until you've done a treewide sweep to fix all uses that will be affected by this. A quick look with `git grep --name-only 'makeBinaryWrapper' | xargs grep -C 2 -e --add-flags` reveals that it's *quite a lot*. Enough that in fact I would recommend making a different flag with better behavior rather than trying to fix an existing flag.~~
