From: "camelpunch" <camelpunch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwig-studio: 5.2.5 -> 5.2.7, fix Onset and Beat detection
Date: Wed, 04 Dec 2024 19:02:40 +0000
Message-ID: <360198.c2518324610@nixpkgs.nixlore.dev>
In-Reply-To: <360198@nixpkgs.nixlore.dev>
References: <360198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360198#issuecomment-2518324610
X-GitHub-Login: camelpunch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's definitely bubblewrap and not the upgrade, because running the `-unwrapped` version makes MIDI work again.

It seems I can add `--dev-bind /dev /dev` to the `bwrap` invocation to make MIDI work. I'll get a PR ready.
