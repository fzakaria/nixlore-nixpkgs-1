From: "code-asher" <code-asher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_code-server_4.91.1_=E2=86=92_4.96.2?=
Date: Wed, 26 Mar 2025 20:04:15 +0000
Message-ID: <361349.c2755627724@nixpkgs.nixlore.dev>
In-Reply-To: <361349@nixpkgs.nixlore.dev>
References: <361349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361349#issuecomment-2755627724
X-GitHub-Login: code-asher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahaha yeah unfortunately VS Code (and thus code-server) switched from `yarn` to `npm` and that seems to make everything much harder, although it could just be my own inexperience with NixOS.

> I did find that the ugly 7 lines to remove the builtInExtensions can be replaced with this one line

Nice!  I suppose the existing code does have one advantage in that it is easier to add more lines, but that may never be necessary.
