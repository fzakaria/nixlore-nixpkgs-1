From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] callFunction: init
Date: Fri, 19 Jan 2024 21:05:13 +0000
Message-ID: <274179.c1901114099@nixpkgs.nixlore.dev>
In-Reply-To: <274179@nixpkgs.nixlore.dev>
References: <274179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274179#issuecomment-1901114099
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's a smaller hammer. For times when you just want to do an `import <function> { ... }` but don't pass N number of arguments.

If you don't need the overriding, `import <function> pkgs` should work pretty well (though you'll need a `...` in the function arguments)
