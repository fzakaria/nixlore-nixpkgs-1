From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update python packages
Date: Sun, 31 Mar 2024 15:51:54 +0000
Message-ID: <300481.rc1545723624@nixpkgs.nixlore.dev>
In-Reply-To: <300481.rc1545700620@nixpkgs.nixlore.dev>
References: <300481@nixpkgs.nixlore.dev> <300481.rc1545700620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300481#discussion_r1545723624
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unstructured-client/default.nix b/pkgs/development/python-modules/unstructured-client/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    requests
> +    six
> +    typing-inspect
> +    typing-extensions
> +    urllib3
> +  ];
> +
> +  # tests do network access

50% of the tests cases fail. I don't think it makes sense for the long term to keep disabling single tests, it will cause to much maintenance burden if they change tests.
I've added a comment.
