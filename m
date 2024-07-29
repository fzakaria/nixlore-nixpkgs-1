From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Mon, 29 Jul 2024 10:23:39 +0000
Message-ID: <318226.c2255556809@nixpkgs.nixlore.dev>
In-Reply-To: <318226@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#issuecomment-2255556809
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> still would need to find a solution to the meson problem -- would need to patch in CMAKE_FIND_ROOT_PATH=${NIX_STORE} somewhere and maybe some other things.

Damn I think I've completely misunderstood cmake's docs on CMAKE_FIND_ROOT_PATH, because I thought at first it was precisely like CMAKE_PREFIX_PATH, just more controllable thanks to the `DCMAKE_FIND_ROOT_PATH_MODE_*` bool options 😱
