From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sbcl: bootstrap from CLISP on supported systems
Date: Wed, 25 Oct 2023 17:16:23 +0000
Message-ID: <263065.c1779719920@nixpkgs.nixlore.dev>
In-Reply-To: <263065@nixpkgs.nixlore.dev>
References: <263065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263065#issuecomment-1779719920
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, segfault at x86_64-darwin… should we use boostrap SBCL there then until someone with a machine investigates?

(aarch64-linux reminds us that the change slows down the bootstrap, but I guess we can tolerate the regression…)
