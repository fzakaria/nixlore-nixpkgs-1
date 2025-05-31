From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] squid: add missing binaries to libexec
Date: Sat, 31 May 2025 20:55:04 +0000
Message-ID: <412745.c2925719127@nixpkgs.nixlore.dev>
In-Reply-To: <412745@nixpkgs.nixlore.dev>
References: <412745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412745#issuecomment-2925719127
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears the requested binary, among some other stuff, is missing because we call `make build` instead of `make all`. As the `INSTALL` file advises `make all` we should follow upstreams advice.
