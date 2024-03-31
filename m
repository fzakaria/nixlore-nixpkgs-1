From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update python packages
Date: Sun, 31 Mar 2024 14:29:47 +0000
Message-ID: <300481.rc1545701239@nixpkgs.nixlore.dev>
In-Reply-To: <300481.patch.05ae033d2d52@nixpkgs.nixlore.dev>
References: <300481@nixpkgs.nixlore.dev> <300481.patch.05ae033d2d52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300481#discussion_r1545701239
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unstructured/default.nix b/pkgs/development/python-modules/unstructured/default.nix
> @@ -57,28 +71,81 @@
> [...]
> -    gcs = []; # gcsfs fsspec
> -    elasticsearch = [ elasticsearch8 jq ];
> -    dropbox = []; # dropboxdrivefs fsspec
> -    confluence = [ atlassian-python-api ];
> +    # weaviate = []
> +
> +    # all legacy requirements
> +    huggingflace = [

Is this a typo upstream?
