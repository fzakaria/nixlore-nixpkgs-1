From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lomiri.lomiri-schemas: 0.1.5 -> 0.1.6
Date: Tue, 07 Jan 2025 22:37:31 +0000
Message-ID: <370966.c2576360350@nixpkgs.nixlore.dev>
In-Reply-To: <370966@nixpkgs.nixlore.dev>
References: <370966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370966#issuecomment-2576360350
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So… I assume the error doesn't reproduce at all for you anymore? Or if it was flaky, then you did afew rebuilds as asked to make _sure_ this fixes it?

I did requeue the nixpkgs-review job. That should be just a data race that disabling parallel tests solved.
