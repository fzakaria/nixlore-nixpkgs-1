From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Francis: init at 1.1.0
Date: Tue, 09 Apr 2024 10:35:54 +0000
Message-ID: <298182.rc1557412109@nixpkgs.nixlore.dev>
In-Reply-To: <298182.patch.0759a5cffee1@nixpkgs.nixlore.dev>
References: <298182@nixpkgs.nixlore.dev> <298182.patch.0759a5cffee1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298182#discussion_r1557412109
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/francis/package.nix b/pkgs/by-name/fr/francis/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  cmakeFlags = [
> +    # fix can't find Qt6QmlCompilerPlusPrivate
> +    "-DQT_NO_FIND_QMLSC=TRUE"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Francis uses the well-known pomodoro technique to help you get more productive";

```suggestion
    description = "Using the well-known pomodoro technique to help you get more productive";
```
