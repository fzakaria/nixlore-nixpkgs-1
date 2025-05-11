From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.strings: init toCamelCase
Date: Sun, 11 May 2025 23:26:30 +0000
Message-ID: <402372.rc2083648251@nixpkgs.nixlore.dev>
In-Reply-To: <402372.rc2077494657@nixpkgs.nixlore.dev>
References: <402372@nixpkgs.nixlore.dev> <402372.rc2077494657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402372#discussion_r2083648251
X-GitHub-Login: HeitorAugustoLN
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

Added :)
