From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/qt: refresh
Date: Sun, 11 Feb 2024 07:12:38 +0000
Message-ID: <287169.rc1485504775@nixpkgs.nixlore.dev>
In-Reply-To: <287169.rc1482563290@nixpkgs.nixlore.dev>
References: <287169@nixpkgs.nixlore.dev> <287169.rc1482563290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287169#discussion_r1485504775
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/qt.section.md b/doc/languages-frameworks/qt.section.md
> @@ -11,23 +11,20 @@ pure and explicit at build-time, at the cost of introducing an extra indirection
> [...]
>    pname = "myapp";
>    version = "1.0";
>  
> -  buildInputs = [ qtbase ];
> -  nativeBuildInputs = [ wrapQtAppsHook ];
> +  buildInputs = [ qt6.qtbase ];
> +  nativeBuildInputs = [ qt6.wrapQtAppsHook ];
>  }

Do we really need one? It feels pretty obvious to me.
