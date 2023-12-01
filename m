From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] appimageTools.wrapAppImage: remove version from `pname`
Date: Fri, 01 Dec 2023 12:37:28 +0000
Message-ID: <271071.r1759720521@nixpkgs.nixlore.dev>
In-Reply-To: <271071@nixpkgs.nixlore.dev>
References: <271071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271071#pullrequestreview-1759720521
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please split this out into two PRs. One making it possible to pass pname + version into appimage tools and one changing all the bad `name` usages in packaged appimages to land after the first one. It's hard to review the actual change when there's 82 commits that don't really have anything to do with it. Honestly, the adjustments should probably all be one big `tree-wide:` commit.

I've tried adding pname support to appimage tools "properly" a little while ago but haven't found the time to finish it yet.
