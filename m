From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/systemd: remove support for legacy cgroup hierachy
Date: Wed, 31 Jul 2024 10:29:06 +0000
Message-ID: <331248.c2260191478@nixpkgs.nixlore.dev>
In-Reply-To: <331248@nixpkgs.nixlore.dev>
References: <331248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331248#issuecomment-2260191478
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc @Artturin as this breaks some behaviour of the ananicy module and I can't really fix it? https://gitlab.com/ananicy-cpp/ananicy-cpp/-/issues/40

cgroupsv1 are dead, and have been for years. If this project didn't react on it, it'll probably stop working alltogether at some point, if they don't act. You can try the workaround provided above, but you're on your own, and probably should look for alternatives or fix it yourself.
