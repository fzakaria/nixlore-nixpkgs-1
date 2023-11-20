From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Take advantage of section descriptions
Date: Mon, 20 Nov 2023 16:36:03 +0000
Message-ID: <268619.rc1399468145@nixpkgs.nixlore.dev>
In-Reply-To: <268619.patch.055ba65fed8e@nixpkgs.nixlore.dev>
References: <268619@nixpkgs.nixlore.dev> <268619.patch.055ba65fed8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268619#discussion_r1399468145
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1,5 +1,5 @@
> +/* Operations on attribute sets. */
>  { lib }:
> -# Operations on attribute sets.

Why doesn't nixdoc support `#` as a comment character? A design choice?
