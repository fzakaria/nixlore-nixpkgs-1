From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtraceevent: 1.8.0 -> 1.8.1
Date: Sun, 31 Dec 2023 16:17:16 +0000
Message-ID: <277718.r1799674339@nixpkgs.nixlore.dev>
In-Reply-To: <277718@nixpkgs.nixlore.dev>
References: <277718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277718#pullrequestreview-1799674339
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise LGTM.

Changelog is [here](https://git.kernel.org/pub/scm/libs/libtrace/libtraceevent.git/tag/?h=libtraceevent-1.8.1) and looks harmless. `nixpkgs-review` also didn't found any build problem so far (still waiting for 2 libre kernel builds, but don't expect problems there). `trace-cmd` works.
