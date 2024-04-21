From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Sun, 21 Apr 2024 16:14:03 +0000
Message-ID: <294504.c2068121825@nixpkgs.nixlore.dev>
In-Reply-To: <294504@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-2068121825
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Removing the -flto flag fixes the linker issue for me (https://github.com/NixOS/nixpkgs/issues/19098), but there are still cyclic dependencies.

Well, yeah, that's the point of adding `-flto` - removing those (cyclic) dependencies. Hmmm :/
