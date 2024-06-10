From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] v8: mark vulnerable, move dependents to `nodejs.libv8`
Date: Mon, 10 Jun 2024 21:48:25 +0000
Message-ID: <315851.c2159345931@nixpkgs.nixlore.dev>
In-Reply-To: <315851@nixpkgs.nixlore.dev>
References: <315851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315851#issuecomment-2159345931
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Technically and theoretically we could tie `v8` and `chromium` bumps together.

Especially because `v8`'s release cycle is more or less "the latest stable v8 version is whatever chromium stable uses and ships with".

We, the current `chromium.meta.maintainers` (@networkException and I), however, are already at capacity.

So I would heavily prefer the solution with `nodejs.libv8` and simply marking `v8` and insecure and dropping it eventually :)
