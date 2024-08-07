From: "TheRedstoneDEV-DE" <TheRedstoneDEV-DE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drumkv1: 0.9.23 -> 1.0.0 (+fix LV2 Qt UI issues)
Date: Wed, 07 Aug 2024 16:41:53 +0000
Message-ID: <326887.c2273885243@nixpkgs.nixlore.dev>
In-Reply-To: <326887@nixpkgs.nixlore.dev>
References: <326887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326887#issuecomment-2273885243
X-GitHub-Login: TheRedstoneDEV-DE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now reworked my commits (and dropped the merge), I hope I implemented everything correctly...
I have also done some more research on the problem I had and created an issue at upstream. I also implemented a more elegant, temporary fix that could be used until upstream fixed the problem (It had to do with "CMAKE_INSTALL_LIBDIR" being set to a absolute path, which was not accounted for in upstream's CMakeLists ; I hope this isn't a problem).
*update:* I think ofborg-eval fails because of the conflicts in the default.nix file (this was the actual reason why I updated the branch), they shouldn't be hard to resolve (it's just one line)...
Anyways if I still somehow got something wrong, I hope I don't steel you too much time, like I wrote, this is my first contribution to nixpkgs...
