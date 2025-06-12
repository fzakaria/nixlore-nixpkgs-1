From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_22: re-add patch to fix sandboxed builds using gyp on Darwin
Date: Thu, 12 Jun 2025 10:12:32 +0000
Message-ID: <416077.c2966008371@nixpkgs.nixlore.dev>
In-Reply-To: <416077@nixpkgs.nixlore.dev>
References: <416077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416077#issuecomment-2966008371
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nit: it might be better to refactor `gyp-patches.nix` to get the patch from there, but the current approach also LGTM.

I'm able to build this when rebased on top of `staging-next`.
