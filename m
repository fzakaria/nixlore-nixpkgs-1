From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {libllvm,isl,libiberty,libmpc}: fix references to /usr/bin/uname on native FreeBSD
Date: Tue, 19 Nov 2024 18:15:34 +0000
Message-ID: <356763.c2486425578@nixpkgs.nixlore.dev>
In-Reply-To: <356763@nixpkgs.nixlore.dev>
References: <356763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356763#issuecomment-2486425578
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems okay to me, but maybe it's wiser to add `updateAutotoolsGnuConfigScriptsHook` to `stdenv`'s `extraNativeBuildInputs` by default like we use for Linux? I would expect that this nuclear option would work better overall for a platform with a limited number of maintainers.
