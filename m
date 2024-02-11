From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/qt: refresh
Date: Sun, 11 Feb 2024 08:03:06 +0000
Message-ID: <287169.rc1485521336@nixpkgs.nixlore.dev>
In-Reply-To: <287169.rc1485510982@nixpkgs.nixlore.dev>
References: <287169@nixpkgs.nixlore.dev> <287169.rc1485510982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287169#discussion_r1485521336
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/qt.section.md b/doc/languages-frameworks/qt.section.md
> @@ -3,72 +3,61 @@
> [...]
>  ```
>  
>  The entries are passed as arguments to [wrapProgram](#fun-wrapProgram).
>  
> -Set `dontWrapQtApps` to stop applications from being wrapped automatically.
> -Wrap programs manually with `wrapQtApp`, using the syntax of
> -[wrapProgram](#fun-wrapProgram):
> +If you need more control over the wrapping process, set `dontWrapQtApps` to disable automatic wrapped generation,

Nice catch, fixed.
