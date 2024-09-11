From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.RPostgres: add postgresql to nativeBuildInputs
Date: Wed, 11 Sep 2024 18:32:32 +0000
Message-ID: <341226.c2344396921@nixpkgs.nixlore.dev>
In-Reply-To: <341226@nixpkgs.nixlore.dev>
References: <341226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341226#issuecomment-2344396921
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not familiar with the package, but when trying the example from the readme [here](https://github.com/r-dbi/RPostgres?tab=readme-ov-file#basic-usage), I get the following error:
```
r$> con <- dbConnect(RPostgres::Postgres())
 
Error: connection to server on socket "/run/postgresql/.s.PGSQL.5432" failed: No such file or directory
        Is the server running locally and accepting connections on that socket?

```
Is it working for you?
