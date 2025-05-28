From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql: build fails in check step due to tzinfo newer than testdata calibration
Date: Wed, 28 May 2025 12:23:32 +0000
Message-ID: <411722.c2916106426@nixpkgs.nixlore.dev>
In-Reply-To: <411722@nixpkgs.nixlore.dev>
References: <411722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411722#issuecomment-2916106426
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `Linux 6.14.0, NixOS, 25.05 (Warbler), 25.05.20250330.52faf48`

While your system says "25.05", this is actually quite an old checkout from end of March.

We currently have PostgreSQL 17.5 in both unstable and stable (25.05). So this is just a matter of updating your system, I think.
