From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_lib/systems:_use_execline=E2=80=99s_exec_instea?= =?utf-8?q?d_of_runtimeShell?=
Date: Mon, 29 Jul 2024 22:25:01 +0000
Message-ID: <324071.r2206200256@nixpkgs.nixlore.dev>
In-Reply-To: <324071@nixpkgs.nixlore.dev>
References: <324071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324071#pullrequestreview-2206200256
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think we probably don't need to duplicate the [exec](https://skarnet.org/software/execline/exec.html) program we already have packaged — the package containing it is tiny.
