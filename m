From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrayUtilities: init
Date: Wed, 11 Jun 2025 14:18:55 +0000
Message-ID: <385960.rc2140325118@nixpkgs.nixlore.dev>
In-Reply-To: <385960.rc2094199750@nixpkgs.nixlore.dev>
References: <385960@nixpkgs.nixlore.dev> <385960.rc2094199750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385960#discussion_r2140325118
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/arrayUtilities/getMapKeys/getMapKeys.bash b/pkgs/build-support/setup-hooks/arrayUtilities/getMapKeys/getMapKeys.bash
> @@ -0,0 +1,40 @@
> +# shellcheck shell=bash
> +
> +# getMapKeys
> +# Appends a sorted array of the keys of the input associative array to the output arrray.
> +#

So it's only a one-liner if we get rid of the implied sorting. What's the idea behind that? It's kind of a hidden behavior - but ultimately the only *difference* between this function and the native bash syntax. So why should I (know to) use this? Not 100% clear, yet.

Also: If we change `sortArray` to be non-appending, would `getMapKeys` be the same non-appending style? I think that would make sense.
