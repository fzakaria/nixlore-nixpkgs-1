From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libpq: init at 17.2
Date: Mon, 20 Jan 2025 08:38:19 +0000
Message-ID: <359659.c2601756611@nixpkgs.nixlore.dev>
In-Reply-To: <359659@nixpkgs.nixlore.dev>
References: <359659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359659#issuecomment-2601756611
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bisect says [546ece5](https://github.com/NixOS/nixpkgs/commit/546ece569b66f3995839ffe87726177831aca72e) `libpq: init at 17.2` broke the `pg-dump-anon.tests` eval in `staging` as:

Thanks for the report. Will look into it later today.
