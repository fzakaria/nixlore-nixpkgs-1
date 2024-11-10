From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninja_1_11: 1.11.1 -> 1.13.2
Date: Sun, 10 Nov 2024 13:56:33 +0000
Message-ID: <354504.c2466746479@nixpkgs.nixlore.dev>
In-Reply-To: <354504@nixpkgs.nixlore.dev>
References: <354504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354504#issuecomment-2466746479
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, it shouldn’t have opened this PR, according to [the docs](https://nix-community.github.io/nixpkgs-update/nixpkgs-maintainer-faq/#nixpkgs-maintainer-faq):

> Some attrpaths have versions appended to the end of them, like ruby_3_0, the new version has to be compatible with this "Path pin". Here are some examples:
>
> ```
> -- >>> versionCompatibleWithPathPin "libgit2_0_25" "0.25.3"
> -- True
> --
> -- >>> versionCompatibleWithPathPin "owncloud90" "9.0.3"
> -- True
> --
> -- >>> versionCompatibleWithPathPin "owncloud-client" "2.4.1"
> -- True
> --
> -- >>> versionCompatibleWithPathPin "owncloud90" "9.1.3"
> -- False
> --
> -- >>> versionCompatibleWithPathPin "nodejs-slim-10_x" "11.2.0"
> -- False
> --
> -- >>> versionCompatibleWithPathPin "nodejs-slim-10_x" "10.12.0"
> -- True
> ```

Maybe we should open an issue.
