From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_{libGL,libGLU,libglut}:_don=E2=80=99t_use_depre?= =?utf-8?q?cated_stubs_on_Darwin?=
Date: Mon, 21 Apr 2025 21:21:19 +0000
Message-ID: <400427.c2819530251@nixpkgs.nixlore.dev>
In-Reply-To: <400427@nixpkgs.nixlore.dev>
References: <400427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400427#issuecomment-2819530251
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switched this to `null` instead, and added back all the changes I had to make for eval to pass when I was trying that out originally one by one, as if it’d be any different this time just because the things that break it are so silly. Oh well. I’m not sure if `null` is actually the ideal thing here, but `apple-sdk` is sort of wrong/weird in the multi‐version case, and `libintl` is precedent for doing it this way, so… here it is.
