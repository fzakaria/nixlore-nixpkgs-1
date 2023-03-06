From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `name` should be package name, not store path name
Date: Mon, 06 Mar 2023 12:26:29 +0000
Message-ID: <295034.c1988793312@nixpkgs.nixlore.dev>
In-Reply-To: <295034@nixpkgs.nixlore.dev>
References: <295034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295034#issuecomment-1988793312
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we even need to have a package name for anything other then legacy commands like `nix-env`? Why not just use the attribute path as the canonical package name?

We do need something to base the store path on (as a convenience when looking at store entries) but keeping the `name` an opaque string with no codified relation to package/project name will be sufficient for that.
