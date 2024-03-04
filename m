From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/qt: minor fixes
Date: Mon, 04 Mar 2024 07:45:58 +0000
Message-ID: <293163.rc1510706655@nixpkgs.nixlore.dev>
In-Reply-To: <293163.rc1510684605@nixpkgs.nixlore.dev>
References: <293163@nixpkgs.nixlore.dev> <293163.rc1510684605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293163#discussion_r1510706655
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/qt.section.md b/doc/languages-frameworks/qt.section.md
> @@ -23,10 +23,12 @@ stdenv.mkDerivation {
>  }
>  ```
>  
> +The same goes for Qt5 where libraries and tools are under `libsForQt5`.

I'm also confused with this. Looks like some libraries aren't exposed in `qt5` set? For example, `libsForQt5.qzxing` exists, but `qt5.qzxing` doesn't.
