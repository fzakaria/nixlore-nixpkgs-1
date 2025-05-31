From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixpkgs-manual: enable Markdown formatting with Prettier (using markdown lists)
Date: Sat, 31 May 2025 21:14:36 +0000
Message-ID: <406256.c2925740904@nixpkgs.nixlore.dev>
In-Reply-To: <406256@nixpkgs.nixlore.dev>
References: <406256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406256#issuecomment-2925740904
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> prettier must be part of treefmt and not hidden in a non-autofixable-passhtru-test

@wolfgangwalther  Oh yeah I completely lost track of that. Of course, why wouldn't the check be part of the build itself such that it would fail with a suggestion to run `nix-shell doc --run prettier`? At the very least the invocation should be available as a single command in the devshell, as the other helpers.
