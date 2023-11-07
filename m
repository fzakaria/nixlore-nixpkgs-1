From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init haystack
Date: Tue, 07 Nov 2023 15:09:50 +0000
Message-ID: <265845.rc1385075736@nixpkgs.nixlore.dev>
In-Reply-To: <265845@nixpkgs.nixlore.dev>
References: <265845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265845#discussion_r1385075736
X-GitHub-Login: natsukium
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

```suggestion
    elasticsearch = elasticsearch7;
```
I think `farm-haystack` is this package itself.
