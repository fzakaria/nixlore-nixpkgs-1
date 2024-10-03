From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.nbd: init at 1.20.2
Date: Thu, 03 Oct 2024 11:34:27 +0000
Message-ID: <345908.c2391194061@nixpkgs.nixlore.dev>
In-Reply-To: <345908@nixpkgs.nixlore.dev>
References: <345908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345908#issuecomment-2391194061
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The documentation for [`throw`](https://nix.dev/manual/nix/2.18/language/builtins.html#builtins-throw) highlights the difference with `assert`.

However, in practice, I cannot spot any run-time difference between before and after the change you propose. So my question stay: why do you suggest this change?
