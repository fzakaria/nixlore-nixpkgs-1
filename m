From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lvm2: incorrect profile subdir
Date: Sun, 19 Jan 2025 14:54:47 +0000
Message-ID: <369732.c2600893941@nixpkgs.nixlore.dev>
In-Reply-To: <369732@nixpkgs.nixlore.dev>
References: <369732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369732#issuecomment-2600893941
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix is unfortunately a costly rebuild, so not easy to test before merging to `staging`… As I did run NixOS tests, I guess I could also try to build a `buildFHSEnv` invocation that fails for you. However, just adding `lvm2` works, what should I specify?
