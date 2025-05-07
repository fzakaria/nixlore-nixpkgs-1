From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.strings: init toCamelCase
Date: Wed, 07 May 2025 12:17:17 +0000
Message-ID: <402372.rc2077494657@nixpkgs.nixlore.dev>
In-Reply-To: <402372.patch.24e8a790b73b@nixpkgs.nixlore.dev>
References: <402372@nixpkgs.nixlore.dev> <402372.patch.24e8a790b73b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402372#discussion_r2077494657
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -969,6 +969,13 @@ runTests {
>  
>    testToSentenceCasePath = testingThrow (strings.toSentenceCase ./.);
>  
> +  testToCamelCase = {
> +    expr = strings.toCamelCase "hello world";
> +    expected = "helloWorld";
> +  };

If this function has the ability to 
>    Handles snake_case, PascalCase,
>    kebab-case strings as well as strings delimited by spaces

These features should have tests as well.
