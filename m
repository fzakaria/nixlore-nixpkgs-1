From: "stfnx" <stfnx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Forgejo: Can't use SECRET_URIs
Date: Mon, 23 Oct 2023 13:20:57 +0000
Message-ID: <262802.c1775182301@nixpkgs.nixlore.dev>
In-Reply-To: <262802@nixpkgs.nixlore.dev>
References: <262802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262802#issuecomment-1775182301
X-GitHub-Login: stfnx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really solved but still all of those issues are closed.
How should we progress now?

> Gitea requires that the "app.ini" should be writable by itself, it's not well documented but many functions depend on this fact.

This seems to be a problem, since the Nix store will never be writeable, right?
While copying the file to the destination would work, it will be stateful, which we typically don't want in Nix-land.

Anything I can do to bring this forward?
