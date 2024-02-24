From: "simonhollingshead" <simonhollingshead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_zimlib_8.2.0_=E2=86=92_9.1.0?=
Date: Sat, 24 Feb 2024 16:38:41 +0000
Message-ID: <290745.c1962418338@nixpkgs.nixlore.dev>
In-Reply-To: <290745@nixpkgs.nixlore.dev>
References: <290745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290745#issuecomment-1962418338
X-GitHub-Login: simonhollingshead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason I initially filed this is that both 9.0.0 and 9.1.0 have a compilation error (mismatched-new-delete).  However, it seems perfectly safe to bring it down to a warning, so I'll open the PR for this one as well.
