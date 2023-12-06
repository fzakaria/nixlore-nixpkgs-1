From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/fetchpijul: Add cacert dependency, set impureEnvVars, and enable strictDeps
Date: Wed, 06 Dec 2023 21:04:31 +0000
Message-ID: <272520.c1843688595@nixpkgs.nixlore.dev>
In-Reply-To: <272520@nixpkgs.nixlore.dev>
References: <272520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272520#issuecomment-1843688595
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also added `strictDeps = true` so that pijul doesn't need to be fetched when using sources obtained with `fetchpijul`.

Why was that the case before? This is unexpected to me.
