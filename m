From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] handheld-daemon: 1.1.0 -> 2.6.4
Date: Tue, 16 Apr 2024 19:34:16 +0000
Message-ID: <303846.c2059794452@nixpkgs.nixlore.dev>
In-Reply-To: <303846@nixpkgs.nixlore.dev>
References: <303846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303846#issuecomment-2059794452
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, this whole refactoring thing feels like it's needlessly blocking the merge.

@NickCao, would you be amenable to merging this as it originally was with `sed`, and then @toast003 can break the `substituteInPlace` refactor into a new PR that includes both these sites, as well as the original in `hid`?
