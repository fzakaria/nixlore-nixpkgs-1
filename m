From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/weechat: non-default `root` fails because no HOME for screen
Date: Mon, 13 Oct 2025 06:06:58 +0000
Message-ID: <390443.c3395984009@nixpkgs.nixlore.dev>
In-Reply-To: <390443@nixpkgs.nixlore.dev>
References: <390443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390443#issuecomment-3395984009
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened a PR #451570 to revert the change, since I think it has completely broken the weechat service. :/
