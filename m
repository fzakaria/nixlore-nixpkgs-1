From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jikken: init at 0.7.1
Date: Thu, 02 May 2024 17:16:31 +0000
Message-ID: <305885.rc1588006017@nixpkgs.nixlore.dev>
In-Reply-To: <305885.rc1587662893@nixpkgs.nixlore.dev>
References: <305885@nixpkgs.nixlore.dev> <305885.rc1587662893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305885#discussion_r1588006017
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ji/jikken/package.nix b/pkgs/by-name/ji/jikken/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    ++ lib.optionals stdenv.isDarwin [
> +      darwin.apple_sdk.frameworks.IOKit
> +      darwin.apple_sdk.frameworks.Security
> +    ];
> +
> +  meta = with lib; {
> +    description = "A powerful, source control friendly REST API testing toolkit";
> +    homepage = "https://github.com/jikkenio/jikken";

The update bot *also* works without an `updateScript`, based on Repology metadata, but Repology only knows of another source for jikken (the Chocolatey software distro for Windows) so I'm not sure how quickly it would pick up on new jikken releases.
