From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stem: init at 1.8.2
Date: Fri, 05 Apr 2024 01:41:35 +0000
Message-ID: <301559.c2038593040@nixpkgs.nixlore.dev>
In-Reply-To: <301559@nixpkgs.nixlore.dev>
References: <301559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301559#issuecomment-2038593040
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

some additional context. orignally stem was being added to by-name hierarchy, which automatically imports file

then there was discussion about stem being used as python library, which is why move to pks/development was made.

if this is indeed python library it will need to be placed in `pkgs/development/python-modules/` and imported in pkgs/top-level/python-packages

it all depends on how stem was meant to be used. @Tochiaha are you using stem for anything ? if so, how are you using it
