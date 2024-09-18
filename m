From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib.formats.xml: init
Date: Wed, 18 Sep 2024 19:03:24 +0000
Message-ID: <342633.rc1765563140@nixpkgs.nixlore.dev>
In-Reply-To: <342633.patch.a468405d67ff@nixpkgs.nixlore.dev>
References: <342633@nixpkgs.nixlore.dev> <342633.patch.a468405d67ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342633#discussion_r1765563140
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/tests/formats.nix b/pkgs/pkgs-lib/tests/formats.nix
> @@ -469,4 +469,29 @@ in runBuildTests {
> [...]
> +      <root class="example" id="123">
> +        <child1 name="child1Name">text node</child1>
> +        <child2>
> +          <grandchild>This is a grandchild text node.</grandchild>
> +        </child2>
> +      </root>
> +    '';
> +  };

How would namespaces look?

Does definition merging work as expected?
