From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsStatic.postgrest (darwin)
Date: Mon, 07 Jul 2025 12:39:50 +0000
Message-ID: <422911.c3044896603@nixpkgs.nixlore.dev>
In-Reply-To: <422911@nixpkgs.nixlore.dev>
References: <422911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422911#issuecomment-3044896603
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With #383165, I was able to try GHC 9.6 and GHC 9.8 - they have the same seg fault. GHC 9.10 and up doesn't build PostgREST in nixpkgs without overrides, yet, so didn't try that.
