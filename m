From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pgvectorscale: init at 0.7.0, buildPgrxExtension: support cargo workspaces
Date: Fri, 28 Mar 2025 17:54:20 +0000
Message-ID: <393689.c2762055341@nixpkgs.nixlore.dev>
In-Reply-To: <393689@nixpkgs.nixlore.dev>
References: <393689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393689#issuecomment-2762055341
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is there anything else to discuss about this change?

Not from my side, I wanted to give the two maintainers of `buildPgrxExtension` a chance to chime in for the change regarding that part, I don't have much opinion there...

> Note: this seems to require AVX, at least the package fails to build on VMs with x86_64-v1 enabled. AFAIK we still don't have a way to expose this, right? Because this is a case where building with support for vector extensions looks reasonable to me.

... and literally no idea about this part ;)
