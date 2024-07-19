From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bant: 0.1.5 -> 0.1.6
Date: Fri, 19 Jul 2024 16:37:45 +0000
Message-ID: <328474.c2239611072@nixpkgs.nixlore.dev>
In-Reply-To: <328474@nixpkgs.nixlore.dev>
References: <328474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328474#issuecomment-2239611072
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't need `git`, as there is no `.git/` dir anyway, and the version information comes from the `MODULE.bazel`.
So it can be removed from the dependencies and `nativeBuildInputs`.
