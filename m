From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_Update_code-cursor_to_version_0.47.9,_including?= =?utf-8?q?_new_download_URLs_and=E2=80=A6?=
Date: Wed, 26 Mar 2025 20:01:51 +0000
Message-ID: <393308.c2755622775@nixpkgs.nixlore.dev>
In-Reply-To: <393308@nixpkgs.nixlore.dev>
References: <393308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393308#issuecomment-2755622775
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hate to say no to a first-time contributor yet I can't approve this. There are build errors on Linux (you have to look at the build log to see the copy errors in the install phase) and version mismatches (0.47.8 Darwin vs. 0.47.9 Linux).

Please read through #392555 to understand where we are.
