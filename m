From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixpkgs-manual: init
Date: Fri, 26 Jul 2024 23:03:40 +0000
Message-ID: <311459.rc1693679586@nixpkgs.nixlore.dev>
In-Reply-To: <311459.rc1693660500@nixpkgs.nixlore.dev>
References: <311459@nixpkgs.nixlore.dev> <311459.rc1693660500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311459#discussion_r1693679586
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/doc-support/options-doc.nix b/doc/doc-support/options-doc.nix
> @@ -0,0 +1,28 @@
> [...]
> +      declStr = toString decl;
> +      subpath = lib.removePrefix "/" (lib.removePrefix root declStr);
> +    in
> +    assert lib.hasPrefix root declStr;
> +    {
> +      url = "https://github.com/NixOS/nixpkgs/blob/master/${subpath}";
> +      name = subpath;
> +    };

Ah yes you're right! Mixed things up here :)
