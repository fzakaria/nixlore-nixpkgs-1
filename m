From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/qt: refresh
Date: Thu, 08 Feb 2024 08:08:27 +0000
Message-ID: <287169.rc1482563290@nixpkgs.nixlore.dev>
In-Reply-To: <287169.patch.76081bed3a06@nixpkgs.nixlore.dev>
References: <287169@nixpkgs.nixlore.dev> <287169.patch.76081bed3a06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287169#discussion_r1482563290
X-GitHub-Login: Aleksanaa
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

Please also provide an example for Qt5.
