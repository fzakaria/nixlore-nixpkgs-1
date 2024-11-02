From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: fix `hardeningEnable` with `__structuredAttrs = true;`
Date: Sat, 02 Nov 2024 17:37:48 +0000
Message-ID: <353131.c2453058064@nixpkgs.nixlore.dev>
In-Reply-To: <353131@nixpkgs.nixlore.dev>
References: <353131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353131#issuecomment-2453058064
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> putting structuredAttrs checks all over the place

Couldn't this be achieved by simply unconditionally manually converting `NIX_HARDENING_ENABLE` to space-separated strings somewhere in mkDerivation and avoid needing to add a check to our wrapper scripts?
