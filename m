From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jujutsu: 0.16.0 -> 0.17.0
Date: Fri, 03 May 2024 08:31:38 +0000
Message-ID: <308433.c2092552875@nixpkgs.nixlore.dev>
In-Reply-To: <308433@nixpkgs.nixlore.dev>
References: <308433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308433#issuecomment-2092552875
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you remove `with lib;` in L80 meta? Then use `lib.` explicitly when needed.

I believe this is a convention, I took a look at other packages.
