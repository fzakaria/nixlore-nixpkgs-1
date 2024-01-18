From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] callFunction: init
Date: Thu, 18 Jan 2024 16:56:15 +0000
Message-ID: <274179.c1898862669@nixpkgs.nixlore.dev>
In-Reply-To: <274179@nixpkgs.nixlore.dev>
References: <274179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274179#issuecomment-1898862669
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With that, I'm not convinced that we really need something like callFunction.

It's a smaller hammer. For times when you just want to do an `import <function> { ... }` but don't pass N number of arguments.

As for naming, naming is hard. Just wanted something that was "not a package", `function` came to mind first. Also it's pretty much just facilitating function application; so it seemed appropriate.
