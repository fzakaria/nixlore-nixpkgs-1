From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox-sandbox-shell: replace pkgsStatic with useMusl
Date: Fri, 31 May 2024 20:45:23 +0000
Message-ID: <314845.c2142954839@nixpkgs.nixlore.dev>
In-Reply-To: <314845@nixpkgs.nixlore.dev>
References: <314845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314845#issuecomment-2142954839
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still think `useMusl` is preferable to `pkgsStatic`. It's a really simple zero-dependency package to build and the flag has already been there for years. Though I'm happy to just use the override downstream and close this if there is disagreement.

Fully agree. While `useMusl` might not be the best solution, it's **much** better than what we have right now. It also fixes real problems, for example #303849. There doesn't seem to be a good reason to hold this back.
