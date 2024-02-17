From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lexilang: init at 1.0.1
Date: Sat, 17 Feb 2024 14:42:02 +0000
Message-ID: <281850.rc1493346640@nixpkgs.nixlore.dev>
In-Reply-To: <281850.patch.df1a3263407a@nixpkgs.nixlore.dev>
References: <281850@nixpkgs.nixlore.dev> <281850.patch.df1a3263407a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281850#discussion_r1493346640
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lexilang/default.nix b/pkgs/development/python-modules/lexilang/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    runHook preCheck
> +    ${python.interpreter} test.py
> +    runHook postCheck
> +  '';
> +
> +  meta = with lib; {
> +    description = "Simple, fast dictionary-based language detector for short texts";
> +    homepage = "https://pypi.org/project/LexiLang/";

```suggestion
    homepage = "https://github.com/LibreTranslate/LexiLang";
```

PyPi is not a homepage.
