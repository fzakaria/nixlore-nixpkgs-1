From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: support structuredAttrs in setup hooks
Date: Mon, 10 Jun 2024 16:13:23 +0000
Message-ID: <318614.c2158788752@nixpkgs.nixlore.dev>
In-Reply-To: <318614@nixpkgs.nixlore.dev>
References: <318614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318614#issuecomment-2158788752
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, so @AndersonTorres is listed as maintainer for `scons`, but was not mentioned by ofborg. I assume that's because I only change the `setup-hook.sh` file and not a nix file.

Do I need to mention all maintainers manually in this case? I assumed ofborg would also work by commit prefix `scons:`, but that didn't add the mention either.
