From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steel: init at 0.6.0-unstable-2025-02-27
Date: Sat, 15 Feb 2025 13:58:38 +0000
Message-ID: <380503.c2660936290@nixpkgs.nixlore.dev>
In-Reply-To: <380503@nixpkgs.nixlore.dev>
References: <380503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380503#issuecomment-2660936290
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Unable to create repl history file "/home/mik/.steel/history"

[...]

Failed to save REPL history: No such file or directory (os error 2)
```
It does not work if `~/.steel` does not exist. (Seems to work when cloning the repo and running it with cargo)
