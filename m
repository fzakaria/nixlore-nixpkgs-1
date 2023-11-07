From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init haystack
Date: Tue, 07 Nov 2023 20:00:28 +0000
Message-ID: <265845.rc1385485069@nixpkgs.nixlore.dev>
In-Reply-To: <265845.rc1385075736@nixpkgs.nixlore.dev>
References: <265845@nixpkgs.nixlore.dev> <265845.rc1385075736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265845#discussion_r1385485069
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/haystack/default.nix b/pkgs/development/python-modules/haystack/default.nix
> @@ -0,0 +1,307 @@
> [...]
> +    #   farm-haystack
> +    # ];
> +    # docstores-gpu = [
> +    #   farm-haystack
> +    # ];
> +    # elasticsearch = [
> +    #   farm-haystack
> +    # ];

right, but I've never seen the package itself appear in optional dependencies, this is so weird. I'm not sure how to handle it best, for now, I'll just delete things related to the package.
