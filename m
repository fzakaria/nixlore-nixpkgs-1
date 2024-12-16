From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update unstructured
Date: Mon, 16 Dec 2024 18:38:14 +0000
Message-ID: <365635.rc1887319678@nixpkgs.nixlore.dev>
In-Reply-To: <365635.rc1887067824@nixpkgs.nixlore.dev>
References: <365635@nixpkgs.nixlore.dev> <365635.rc1887067824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365635#discussion_r1887319678
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unstructured/default.nix b/pkgs/development/python-modules/unstructured/default.nix
> @@ -99,31 +123,133 @@ buildPythonPackage {
> [...]
> +    # unstructured-client
> +    urllib3
> +    webencodings
> +    wrapt
>    ];
>  
> +  optional-dependencies = rec {
> +    all-docs = csv ++ docx ++ epub ++ pdf ++ req-markdown ++ odt ++ org ++ pptx ++ xlsx;

all-docs is what they used in their setup.py file.
If you feel strongly about the name though, im happy to change
