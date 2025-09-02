From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.snappy: init at 3.2
Date: Tue, 02 Sep 2025 04:42:36 +0000
Message-ID: <415184.c3243759308@nixpkgs.nixlore.dev>
In-Reply-To: <415184@nixpkgs.nixlore.dev>
References: <415184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415184#issuecomment-3243759308
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs bumped `cython` to version 3.1.2 and now `cypari` won't build.
I'm not sure what this should mean for this PR. I see these two options:
- Pin the version of `cython` used by `cypari` to 3.0.12 as is done upstream.
- Patch `cypari` as in https://github.com/3-manifolds/CyPari/pull/3.
