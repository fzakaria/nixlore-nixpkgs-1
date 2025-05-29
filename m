From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/manual-nixpkgs: build nixpkgs on staging and stable branches
Date: Thu, 29 May 2025 18:32:01 +0000
Message-ID: <412102.rc2114525424@nixpkgs.nixlore.dev>
In-Reply-To: <412102.rc2114509797@nixpkgs.nixlore.dev>
References: <412102@nixpkgs.nixlore.dev> <412102.rc2114509797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412102#discussion_r2114525424
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/pinned-nixpkgs.json b/ci/pinned-nixpkgs.json

This is how I got aware of https://github.com/NixOS/nixpkgs/pull/408871 - I need to update the pin, otherwise the build will fail, because of that PR. The pin precedes it, but the PR depends on changes which are part of the pin.
