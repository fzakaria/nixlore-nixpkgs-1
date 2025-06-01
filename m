From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains: rename pycharm-professional to pycharm, prepare community deprecation
Date: Sun, 01 Jun 2025 16:20:34 +0000
Message-ID: <412971.c2927483495@nixpkgs.nixlore.dev>
In-Reply-To: <412971@nixpkgs.nixlore.dev>
References: <412971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412971#issuecomment-2927483495
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, adding the warnings makes the evaluation fail, so I'm guessing that warnings are not allowed for normal packages. In that case should we just not warn about this and only "break" things once we remove PyCharm Community? I thought a bit of a heads up for users would be nice, but please let me know of better ways to do this.

One idea I have is that we could replace `pycharm-community*` with `deprecated-pycharm-community*` or something and then add deprecated aliases for `pycharm-community*` but that seems silly to me.
