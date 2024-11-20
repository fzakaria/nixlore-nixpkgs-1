From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] postgresqlPackages.timescaledb: 2.14.2 -> 2.17.2; adopt, nixfmt; postgresqlPackages.timescaledb_toolkit: 1.18.0 -> 1.19.0
Date: Wed, 20 Nov 2024 19:04:23 +0000
Message-ID: <348223.c2489342310@nixpkgs.nixlore.dev>
In-Reply-To: <348223@nixpkgs.nixlore.dev>
References: <348223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348223#issuecomment-2489342310
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `postgresql17Packages.timescaledb_toolkit` doesn't build for me with this PR:
> 
> ```
>        > error: unexpected argument '--pg17' found
>        >
>        >   tip: a similar argument exists: '--pg16'
> ```

yes, looks like we need to bump cargo-pgrx too
