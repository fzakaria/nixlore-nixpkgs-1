From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsStatic.postgrest (darwin)
Date: Tue, 08 Jul 2025 15:43:28 +0000
Message-ID: <422911.c3049453925@nixpkgs.nixlore.dev>
In-Reply-To: <422911@nixpkgs.nixlore.dev>
References: <422911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422911#issuecomment-3049453925
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thus, I will try to build PostgREST with GHC 9.10 and see whether that fixes it, too.

Unfortuantely, the PostgREST build is *not* fixed with 9.10.

Edit: Ah, the latest comments in the GHC issue were fairly recent, a few weeks ago. They say this could be fixed in GHC 9.10.3, which is not released, yet.
