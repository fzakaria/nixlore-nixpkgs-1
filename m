From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jam: fix OS determination on linux
Date: Wed, 16 Oct 2024 16:00:41 +0000
Message-ID: <349044.c2417263971@nixpkgs.nixlore.dev>
In-Reply-To: <349044@nixpkgs.nixlore.dev>
References: <349044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349044#issuecomment-2417263971
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could probably also do something like -s CFLAGS=-Dlinux to avoid modifying the sources, but this is fine.

I was worried that jam.h might end up in a dev output or something, but that doesn't seem to be the case.
