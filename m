From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] k3s: use nixosTests.k3s as source reference for tests + minimal refactor
Date: Fri, 12 Jul 2024 20:59:29 +0000
Message-ID: <326575.c2226345575@nixpkgs.nixlore.dev>
In-Reply-To: <326575@nixpkgs.nixlore.dev>
References: <326575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326575#issuecomment-2226345575
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is actually looking like a race condition on the success checks, seems to work fine locally if I change it to `machine.wait_until_succeeds`.

Thank you very much for the fix.
