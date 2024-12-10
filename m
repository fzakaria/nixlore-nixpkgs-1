From: "s1syph0s" <s1syph0s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtool: 2.4.7 -> 2.5.4
Date: Tue, 10 Dec 2024 05:26:59 +0000
Message-ID: <363684.c2530440212@nixpkgs.nixlore.dev>
In-Reply-To: <363684@nixpkgs.nixlore.dev>
References: <363684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363684#issuecomment-2530440212
X-GitHub-Login: s1syph0s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `git rebase --onto upstream/staging... upstream/master` didn't work for me. In the end, I run this command: `git rebase --onto upstream/staging $(git merge-base upstream/staging upstream/master) bump-libtool` and git notifies me `Successfully rebased and updated refs/heads/bump-libtool.`. Would this be right?
