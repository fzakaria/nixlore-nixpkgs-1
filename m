From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: run patchShebangs on the configure script when it's a file
Date: Sat, 11 Nov 2023 12:25:47 +0000
Message-ID: <265738.r1726053325@nixpkgs.nixlore.dev>
In-Reply-To: <265738@nixpkgs.nixlore.dev>
References: <265738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265738#pullrequestreview-1726053325
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I agree with @trofi that

> `if [ -z "${dontPatchConfigure:-}" ]; then`

is a good idea.  Adding it now means the first person who finds a need for it won't have to cause a mass-rebuild.

Reviewed-by: ghost <ghost@users.noreply.github.com>
