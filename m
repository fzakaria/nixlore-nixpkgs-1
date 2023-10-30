From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Add embedded config file with options to `jmusicbot`
Date: Mon, 30 Oct 2023 20:05:42 +0000
Message-ID: <262402.c1785952259@nixpkgs.nixlore.dev>
In-Reply-To: <262402@nixpkgs.nixlore.dev>
References: <262402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262402#issuecomment-1785952259
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Which dropdown?

The one next to "This branch is out-of-date with the base branch". There is a small arrow to the right of "Update branch". I think the easiest fix right now would be `git pull && git reset --hard HEAD~ && git rebase origin/master` in your local nixpkgs clone (assuming you have https://github.com/NixOS/nixpkgs as remote `origin`).
