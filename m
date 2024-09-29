From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.postgresql: fix build
Date: Sun, 29 Sep 2024 18:30:07 +0000
Message-ID: <345289.c2381454532@nixpkgs.nixlore.dev>
In-Reply-To: <345289@nixpkgs.nixlore.dev>
References: <345289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345289#issuecomment-2381454532
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would be good to understand what's wrong with the broken dependencies. Are they not compatible with being built statically in some fundamental way?

They both build fine in pkgsStatic, but PostgreSQL in combination doesn't.

(Edit: I will dig out the error messages and add them as comments or so, let me see)
