From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.filedate: init at 3.0
Date: Thu, 09 May 2024 16:13:55 +0000
Message-ID: <309885.rc1595672364@nixpkgs.nixlore.dev>
In-Reply-To: <309885.patch.2ec7c081dfbc@nixpkgs.nixlore.dev>
References: <309885@nixpkgs.nixlore.dev> <309885.patch.2ec7c081dfbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309885#discussion_r1595672364
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/filedate/default.nix b/pkgs/development/python-modules/filedate/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  buildInputs = [ pip ];
> +
> +  propagatedBuildInputs = [ python-dateutil ];
> +
> +  pythonImportsCheck = [ "filedate" ];
> +
> +  meta = {
> +    description = "Simple, convenient and cross-platform file date changing library.";

```suggestion
    description = "Simple, convenient and cross-platform file date changing library";
```
Please remove a trailing period.
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
