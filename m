From: "michaelfranzl" <michaelfranzl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_exim:_error_while_starting_the_service:_cannot_create_direc?= =?utf-8?q?tory_=E2=80=98/var/spool/exim=E2=80=99:_Permission_denied?=
Date: Tue, 26 Aug 2025 14:55:02 +0000
Message-ID: <385522.c3224523012@nixpkgs.nixlore.dev>
In-Reply-To: <385522@nixpkgs.nixlore.dev>
References: <385522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385522#issuecomment-3224523012
X-GitHub-Login: michaelfranzl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I don't have anything against `PermissionsStartOnly=true`.
> > Just for clarification, by "break down" you mean that in the proposed solutions you have to more carefully say `rm -fR ${spoolDir}/*` instead of being able to bluntly `rm -fR ${spoolDir}`ing the state in order to start over, rigth?
> 
> Yes.

I implemented that solution, successfully tested it, and created a PR: https://github.com/NixOS/nixpkgs/pull/437138
