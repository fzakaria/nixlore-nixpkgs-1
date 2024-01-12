From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komikku: 1.33.0 -> 1.34.2
Date: Fri, 12 Jan 2024 17:32:42 +0000
Message-ID: <280506.c1889696634@nixpkgs.nixlore.dev>
In-Reply-To: <280506@nixpkgs.nixlore.dev>
References: <280506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280506#issuecomment-1889696634
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pure-protobuf got updated in #271586, which just landed on master but not nixos-unstable yet: https://nixpk.gs/pr-tracker.html?pr=271586. Nixpkgs-review rebases your commits onto master, which explains why it does failed. It seems to me pure-protobuf got updated using some sort of automation script without checking whether it builds and without being aware of the build tool change. As the maintainer I didn't even get notified /sigh
