From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] revive: 1.3.7 -> 1.3.9
Date: Wed, 31 Jul 2024 18:08:40 +0000
Message-ID: <329700.c2261101256@nixpkgs.nixlore.dev>
In-Reply-To: <329700@nixpkgs.nixlore.dev>
References: <329700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329700#issuecomment-2261101256
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mgechev/revive/pull/993 introduced a change that requires `go` on the path at runtime.

> linting - retrieving failures channel: command go list: exec: "go": executable file not found in $PATH
