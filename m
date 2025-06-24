From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gettext: 0.22.5 -> 0.25
Date: Tue, 24 Jun 2025 07:55:19 +0000
Message-ID: <405793.c2999227338@nixpkgs.nixlore.dev>
In-Reply-To: <405793@nixpkgs.nixlore.dev>
References: <405793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405793#issuecomment-2999227338
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `libmtp`: fix available at https://github.com/libmtp/libmtp/commit/5e53ee68e61cc6547476b942b6aa9776da5d4eda.
- `xdg-user-dirs`: there's a pending [pull request](https://gitlab.freedesktop.org/xdg/xdg-user-dirs/-/merge_requests/16) for fixing this.
- `wavpack`: nothing upstream; the fix should be similar though.
- `po4a`: haven't looked into it yet. But I remember darwin tests were disabled after the gettext 0.21.1 bump and were never re-enabled, so it's probably not that bad to disable the tests everywhere?
