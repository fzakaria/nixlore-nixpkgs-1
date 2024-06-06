From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: expose unwrapped
Date: Thu, 06 Jun 2024 17:00:30 +0000
Message-ID: <317636.c2152996620@nixpkgs.nixlore.dev>
In-Reply-To: <317636@nixpkgs.nixlore.dev>
References: <317636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317636#issuecomment-2152996620
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the idea is to make it a Python lib, then it should use toPythonModule.

It's not exactly; it's to just let you rewrite the wrapper, and a convenient side effect is being able to use it as a module as well.
