From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add `inheritPath` argument to `writeShellApplication`
Date: Sun, 16 Feb 2025 12:08:57 +0000
Message-ID: <382507.r2619611083@nixpkgs.nixlore.dev>
In-Reply-To: <382507@nixpkgs.nixlore.dev>
References: <382507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382507#pullrequestreview-2619611083
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am wondering if doing this change might have an impact on the purity of the shell.

The way I see this change: It allows to write pure shell scripts, where they were impure before, right?
