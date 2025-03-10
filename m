From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_texlive_2024-20241027_=E2=86=92_2024-final?=
Date: Mon, 10 Mar 2025 08:33:56 +0000
Message-ID: <388423.c2709793267@nixpkgs.nixlore.dev>
In-Reply-To: <388423@nixpkgs.nixlore.dev>
References: <388423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388423#issuecomment-2709793267
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this visible on nixpkgs master?

No, I haven't had enough time to complete the PR. I got the binaries to compile (libs/LuaJIT was the only source of problems), but there are still small things to be done about some new scripts unfortunately. I'll get something out this week.

Regarding 81742 > 1023: I fixed that by truncating the version number differently, to 367 (which at least will be monotonic, unlike Luigi's choice). I suppose this is a quirk of Nixpkgs Darwin because the issue hasn't popped anywhere else.
