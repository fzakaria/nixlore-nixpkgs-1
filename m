From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotlin-interactive-shell: init at 0.5.2
Date: Fri, 02 Feb 2024 23:11:53 +0000
Message-ID: <285902.rc1476859046@nixpkgs.nixlore.dev>
In-Reply-To: <285902.r1860606440@nixpkgs.nixlore.dev>
References: <285902@nixpkgs.nixlore.dev> <285902.r1860606440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285902#discussion_r1476859046
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/ki/package.nix b/pkgs/by-name/ki/ki/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  meta = with lib; {
> +    description = "Kotlin Language Interactive Shell (ki)";
> +    longDescription = ''
> +    The shell is an extensible implementation of Kotlin REPL with a rich set of features including:
> +    - Syntax highlight
> +    - Type inference command
> +    - Downloading dependencies in runtime using Maven coordinates
> +    - List declared symbols

```suggestion
      The shell is an extensible implementation of Kotlin REPL with a rich set of features including:
      - Syntax highlight
      - Type inference command
      - Downloading dependencies in runtime using Maven coordinates
      - List declared symbols
```
