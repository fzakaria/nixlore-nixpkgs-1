From: "GoldsteinE" <GoldsteinE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jjui: 0.7.2 -> 0.8.2
Date: Wed, 02 Apr 2025 19:43:52 +0000
Message-ID: <395559.c2773561413@nixpkgs.nixlore.dev>
In-Reply-To: <395559@nixpkgs.nixlore.dev>
References: <395559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395559#issuecomment-2773561413
X-GitHub-Login: GoldsteinE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86_64-linux
- [x] executables tested on x86_64-linux
- [x] PR contains no new patches

##### Possible improvements

- `jjui --version` shows `(devel)` instead of the version number. This was already the case in master, but it probably should be fixed. (No idea if this can be easily fixed though, it seems like the problem might be coming from `buildGoModule`?)
