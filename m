From: "g-branden-robinson" <g-branden-robinson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_openssh:_`ssh-keygen`=E2=80=99s_man_page_says_=E2=80=9Cline?= =?utf-8?q?s_Ns_=3D_Ns_number=E2=80=9D_instead_of_=E2=80=9Clines=3Dnumber?= =?utf-8?q?=E2=80=9D?=
Date: Tue, 05 May 2026 10:29:33 +0000
Message-ID: <418140.c4378426855@nixpkgs.nixlore.dev>
In-Reply-To: <418140@nixpkgs.nixlore.dev>
References: <418140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418140#issuecomment-4378426855
X-GitHub-Login: g-branden-robinson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The question here is whether the 'previous font' feature (`\fP`) is supposed to allow nesting or not.

It is not.

> I couldn't find a straight answer in https://www.gnu.org/software/groff/manual/groff.html#index-font_002c-previous_002c-selecting-_0028_005cf_005b_005d_002c-_005cfP_0029 , so I can't really tell if this is an `mdoc2man.awk` issue or a `man` issue.

Sorry about that.  [I've updated _groff_'s documentation to attempt to clarify the issue.](https://lists.gnu.org/archive/html/groff-commit/2026-04/msg00360.html)
