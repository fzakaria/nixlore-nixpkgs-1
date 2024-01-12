From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pgadmin: 8.1 -> 8.2, python3Packages.webauthn 1.11.1 -> 2.0.0, python3Packages.flask-security-too: fix pydantic issue
Date: Fri, 12 Jan 2024 21:24:54 +0000
Message-ID: <280556.c1889968699@nixpkgs.nixlore.dev>
In-Reply-To: <280556@nixpkgs.nixlore.dev>
References: <280556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280556#issuecomment-1889968699
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased on current master and found an error, since `flask-security-too` was marked as broken. This was due to a recent merge of https://github.com/NixOS/nixpkgs/pull/271586 (and specifically https://github.com/NixOS/nixpkgs/commit/5fa3852b945e931f21b4e38beb30f3323b7e2e5b). 
I added a fix to use the older version of `pydantic` and it should evaluate now
