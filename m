From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_lib/systems:_use_execline=E2=80=99s_exec_instea?= =?utf-8?q?d_of_runtimeShell?=
Date: Wed, 24 Jul 2024 10:45:21 +0000
Message-ID: <324071.c2247576159@nixpkgs.nixlore.dev>
In-Reply-To: <324071@nixpkgs.nixlore.dev>
References: <324071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324071#issuecomment-2247576159
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about that. I can't always keep up.

Did you try `env --`?
The `--` syntax is also available on darwin.

If that's not a good fit, I'm quite fond of this little program, which I think should always have existed; a simple building block like the `true` and `false` programs, so then I would suggest to make it a proper package, which is easy to find for users when they encounter it in an error message.
