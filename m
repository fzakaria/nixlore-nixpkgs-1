From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_`TCLLIBPATH`_does_not_get_passed_to_git=E2=80=99s_gui_tools?= =?utf-8?q?_(gitk_&_git-gui).?=
Date: Fri, 22 Mar 2024 22:05:44 +0000
Message-ID: <296232.c2016000893@nixpkgs.nixlore.dev>
In-Reply-To: <296232@nixpkgs.nixlore.dev>
References: <296232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296232#issuecomment-2016000893
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looked through the source for git, tk, and tcl, didn't see anything super obvious.

1. what happens when you run `git gui`? do you get any errors?
2. how do you know the error is with `TCLLIBPATH` not getting passed to git?
3. what you get from running `echo $TCLLIBPATH`?
4. what do you get from running `echo "puts [ttk::style theme names]; exit" | wish`?
