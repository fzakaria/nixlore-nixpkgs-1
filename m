From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signald: set jdkOnBuild
Date: Sat, 17 May 2025 11:42:31 +0000
Message-ID: <407902.c2888332253@nixpkgs.nixlore.dev>
In-Reply-To: <407902@nixpkgs.nixlore.dev>
References: <407902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407902#issuecomment-2888332253
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`signald` might just as well be removed entirely. Upstream had no commits in two years and even writes in their description:

> Does not work with the current production Signal servers.

Though there also is the whole `signald` module depending on it, so that's definitely not something for a ZHF PR.
