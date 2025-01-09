From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rune-player: init at 1.1.0
Date: Thu, 09 Jan 2025 02:31:21 +0000
Message-ID: <371478.c2579054831@nixpkgs.nixlore.dev>
In-Reply-To: <371478@nixpkgs.nixlore.dev>
References: <371478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371478#issuecomment-2579054831
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Where does the included `pubspec.lock.json` come from? It diffs from the [upstream repository's `pubspec.lock.json`](https://github.com/Losses/rune/raw/refs/tags/v1.1.0-rc.1/pubspec.lock.json) (53KB vs 47KB).
> 
> Generate using yq. The version provided by upstream is 0.0.0-dev.7, and the version we package is 1.1.0-rc.1

Oh, so upstream's `pubspec.lock.json` and `pubspec.lock` are out-of-sync. `yq . pubspec.lock` does give the same result as in this PR. Maybe we could document the generating command somewhere.
