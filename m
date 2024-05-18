From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hunspellDict.tr_TR: init at 1.1.1
Date: Sat, 18 May 2024 05:02:09 +0000
Message-ID: <311416.rc1605675415@nixpkgs.nixlore.dev>
In-Reply-To: <311416.patch.d98d705974e1@nixpkgs.nixlore.dev>
References: <311416@nixpkgs.nixlore.dev> <311416.patch.d98d705974e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311416#discussion_r1605675415
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
> @@ -967,4 +967,31 @@ rec {
> [...]
> +
> +    dictFileName = "tr_TR";
> +    readmeFile = "README.md";
> +
> +    meta = with lib; {
> +      description = "Hunspell dictionary for Turkish (Turkey) from tdd-ai";
> +      homepage = "https://github.com/tdd-ai/hunspell-tr/";
> +      license = with licenses; [mpl20];

```suggestion
      license = licenses.mpl20;
```
