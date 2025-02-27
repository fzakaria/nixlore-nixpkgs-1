From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_exim:_error_while_starting_the_service:_cannot_create_direc?= =?utf-8?q?tory_=E2=80=98/var/spool/exim=E2=80=99:_Permission_denied?=
Date: Thu, 27 Feb 2025 19:36:49 +0000
Message-ID: <385522.c2688933197@nixpkgs.nixlore.dev>
In-Reply-To: <385522@nixpkgs.nixlore.dev>
References: <385522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385522#issuecomment-2688933197
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, took a long time to find this issue. :D

@waspoza I've drafted two competing solutions, which work equally well: https://github.com/NixOS/nixpkgs/pull/385623, https://github.com/NixOS/nixpkgs/pull/385624

Why two? Because arguably creating the spool directory using systemd-tmpfiles is the proper way, but creating it as the Exim user's home directory seems so much neater to me. :D
