From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.docarray: init at 0.40.0
Date: Sun, 26 May 2024 01:18:19 +0000
Message-ID: <296615.rc1614985719@nixpkgs.nixlore.dev>
In-Reply-To: <296615.patch.ce4a5cec9a16@nixpkgs.nixlore.dev>
References: <296615@nixpkgs.nixlore.dev> <296615.patch.ce4a5cec9a16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296615#discussion_r1614985719
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/docarray/default.nix b/pkgs/development/python-modules/docarray/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +    orjson
> +    pydantic
> +    rich
> +    types-requests
> +    typing-inspect
> +  ];
> +
> +  passthru.optional-dependencies = {

```suggestion
  optional-dependencies = {
```
