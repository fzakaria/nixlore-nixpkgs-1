From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresqlPackages: `override` is not supported
Date: Fri, 25 Apr 2025 18:28:14 +0000
Message-ID: <401819.c2831136359@nixpkgs.nixlore.dev>
In-Reply-To: <401819@nixpkgs.nixlore.dev>
References: <401819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401819#issuecomment-2831136359
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IIUC, the other package sets mostly need this to provide the correct dependencies from the same package set. We don't have any of that, yet. Anything else, that I am missing?

I think `META.json` supports specifying dependencies: https://pgxn.org/spec/#Prereq.Spec

However, currently all nixpkgs built-in PostgreSQL extensions do not depend on other extensions
