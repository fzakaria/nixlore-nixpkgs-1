From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libsForQt5.qt5.qtwebengine on aarch64-darwin
Date: Mon, 05 Aug 2024 14:15:13 +0000
Message-ID: <332495.c2269187027@nixpkgs.nixlore.dev>
In-Reply-To: <332495@nixpkgs.nixlore.dev>
References: <332495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332495#issuecomment-2269187027
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It build fine on  `3be3946fc39517fd879e7389c5145821904101a9~` ==  d2225a1ce36c, but not on 3be3946fc39517fd879e7389c5145821904101a9.

It also build fine on current master (e43dc12efa8fa47dc4efb1e52f579c321dfd7e66) after a `git revert 3be3946fc39517fd879e7389c5145821904101a9`.
