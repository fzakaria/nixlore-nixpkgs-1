From: "DashieTM" <DashieTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tremor-language-server: 0.12.4 -> 0.13.0-rc.11
Date: Sun, 25 May 2025 12:53:25 +0000
Message-ID: <410506.c2907809398@nixpkgs.nixlore.dev>
In-Reply-To: <410506@nixpkgs.nixlore.dev>
References: <410506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410506#issuecomment-2907809398
X-GitHub-Login: DashieTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can, but the current package is broken with the runtime already being on the 0.13.0 rc either way.
The last rc version released for the language server was in 2022 which is what this would update to.

I will leave it in you hands ofc, but this seemed a lot easier than finding the exact dependency that causes the build failure now.
