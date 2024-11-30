From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ant: modernize, update primary name
Date: Sat, 30 Nov 2024 01:48:18 +0000
Message-ID: <360077.c2508780975@nixpkgs.nixlore.dev>
In-Reply-To: <360077@nixpkgs.nixlore.dev>
References: <360077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360077#issuecomment-2508780975
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I know you're following guidance on adding the revision to `.git-blame-ignore-revs`, but something in me rebels against it.

The main reason I went out of my way to add it in this case is because the reformatting reindents the entire `installPhase`, hindering a `git blame` in that case.
