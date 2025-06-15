From: "tarneaux" <tarneaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh-abbr: >=v6.2.0 hangs on `_abbr_init:dependencies`
Date: Sun, 15 Jun 2025 16:39:01 +0000
Message-ID: <417007.c2974223766@nixpkgs.nixlore.dev>
In-Reply-To: <417007@nixpkgs.nixlore.dev>
References: <417007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417007#issuecomment-2974223766
X-GitHub-Login: tarneaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing the "$JOB_QUEUE_TMPDIR/zsh-abbr" directory seems to suppress the bug... And I'm unable to reproduce it again for now.
