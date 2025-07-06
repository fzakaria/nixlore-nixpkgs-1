From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.withPackages.pg_config: fix paths
Date: Sun, 06 Jul 2025 15:53:51 +0000
Message-ID: <419486.c3042069066@nixpkgs.nixlore.dev>
In-Reply-To: <419486@nixpkgs.nixlore.dev>
References: <419486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419486#issuecomment-3042069066
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uhm, we have an `outputChecks.out.disallowedReferences = [ "dev" ]` to confirm that this does *not* happen.

How exactly are you observing this?
