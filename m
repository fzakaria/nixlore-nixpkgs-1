From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Mon, 20 May 2024 18:27:46 +0000
Message-ID: <294504.c2120980246@nixpkgs.nixlore.dev>
In-Reply-To: <294504@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-2120980246
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Make libpq a separate package, which is built independently. Requires rebuilding latest postgres twice - once the full package and once only libpq. This (building twice) was heavily argued against in the related issues. This could possibly be extended to have a single "postgresql client" package, which includes psql and other client binaries and libpq.

Fwiw, there's a `bin` meson target which builds all the client binaries + libpq from what I can tell.
