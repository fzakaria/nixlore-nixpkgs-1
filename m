From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: postgresql_17
Date: Fri, 08 Nov 2024 18:30:01 +0000
Message-ID: <354497.c2465496940@nixpkgs.nixlore.dev>
In-Reply-To: <354497@nixpkgs.nixlore.dev>
References: <354497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354497#issuecomment-2465496940
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and the test is just flaky.

A bit disappointed here after:

> This looks like another funny story I can tell when I found the answer.

;)

Anyway the upstream report is here: https://postgr.es/m/ba8e1bc0-8a99-45b7-8397-3f2e94415e03%40suse.de

The patch to fix it is here: https://github.com/postgres/postgres/commit/af21152268317323480caa790c4a6347110f8085

This will be in next week's minor releases. Until then, we can apply this patch manually.
