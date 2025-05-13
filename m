From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: use more robust directory detection in Bash scripts
Date: Tue, 13 May 2025 15:58:19 +0000
Message-ID: <406230.r2837281813@nixpkgs.nixlore.dev>
In-Reply-To: <406230@nixpkgs.nixlore.dev>
References: <406230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406230#pullrequestreview-2837281813
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR makes these 3 update scripts executable regardless of the current working directory.  This is good.  Would you also fix this issue for `update-from-overlay`?

My main concern is that this adds more complexity than necessary.  For example, probably `readlink` is not needed here.

Let's wait and see what other people say (#406229 #402168) before merging this.

---

@panchoh

Being in a team and being a code owner do not imply commit access.  FYI, the "Nixpkgs committers interest list" issue can be used to apply for commit access.
