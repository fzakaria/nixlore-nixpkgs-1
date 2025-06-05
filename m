From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] solarus{,-quest-editor}: update, modernize and adopt; solarus-launcher: init at 2.0.0
Date: Thu, 05 Jun 2025 23:35:39 +0000
Message-ID: <411457.c2946940654@nixpkgs.nixlore.dev>
In-Reply-To: <411457@nixpkgs.nixlore.dev>
References: <411457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411457#issuecomment-2946940654
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> [nix-shell:~/.cache/nixpkgs-review/pr-411457]$ results/solarus-launcher-x86_64-linux/bin/solarus-launcher
> results/solarus-launcher-x86_64-linux/bin/solarus-launcher: error while loading shared libraries: libQt6Svg.so.6: cannot open shared object file: No such file or directory
> 
> [nix-shell:~/.cache/nixpkgs-review/pr-411457]$ results/solarus-quest-editor-x86_64-linux/bin/solarus-editor
> results/solarus-quest-editor-x86_64-linux/bin/solarus-editor: error while loading shared libraries: libQt6Svg.so.6: cannot open shared object file: No such file or directory
> ```

I've messed that up during refactoring, should be fixed now.
