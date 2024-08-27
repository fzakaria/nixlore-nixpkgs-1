From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [24.05] Various Electron backports
Date: Tue, 27 Aug 2024 19:45:22 +0000
Message-ID: <337776.c2313375243@nixpkgs.nixlore.dev>
In-Reply-To: <337776@nixpkgs.nixlore.dev>
References: <337776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337776#issuecomment-2313375243
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This actually also marks 27 and 28 as EOL, which are used by the following packages that don’t use them on `master`s:

* `blockbench`
* `lx-music-desktop`
* `ride`
* `feishin`
* `obsidian`
* `webtorrent_desktop`

So there’s some more backporting work to do here. I’ll go PR‐hunting in a bit, but I’d appreciate some help.
