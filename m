From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: barman: file errors
Date: Sat, 05 Jul 2025 08:21:34 +0000
Message-ID: <422635.c3038493341@nixpkgs.nixlore.dev>
In-Reply-To: <422635@nixpkgs.nixlore.dev>
References: <422635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422635#issuecomment-3038493341
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> process = subprocess.run(

Looks like it's caused by `file` not in path.  Try again with `pkgs.file` in path?
