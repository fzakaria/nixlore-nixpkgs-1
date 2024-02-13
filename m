From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unix-privesc-check: init at 1.4
Date: Tue, 13 Feb 2024 09:25:24 +0000
Message-ID: <287629.c1940888828@nixpkgs.nixlore.dev>
In-Reply-To: <287629@nixpkgs.nixlore.dev>
References: <287629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287629#issuecomment-1940888828
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively could you run `which` in your shell, to check whether your `Path` already contains the `file` and `strings` programs.
```
$ which which
which: shell built-in command
$ which file
file not found
$ which strings
strings not found
```
