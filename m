From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] normcap: 0.4.4 -> 0.5.4
Date: Thu, 28 Dec 2023 16:20:51 +0000
Message-ID: <275063.c1871316351@nixpkgs.nixlore.dev>
In-Reply-To: <275063@nixpkgs.nixlore.dev>
References: <275063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275063#issuecomment-1871316351
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unable to reproduce your failure on master, it may have been temporary?

I disabled the test `tests/integration/test_tray_menu.py` which is new in this bump. It tests darwin functionality which is unlikely available in the sandbox.
