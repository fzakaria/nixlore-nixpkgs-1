From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qt6: 6.6.3 -> 6.7.0
Date: Wed, 03 Apr 2024 16:37:58 +0000
Message-ID: <300933.c2035080426@nixpkgs.nixlore.dev>
In-Reply-To: <300933@nixpkgs.nixlore.dev>
References: <300933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300933#issuecomment-2035080426
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> qtdeclarative-everywhere-src-6.7.0/src/qml/qml/qqmlglobal.cpp:616:24: error: aligned allocation function of type 'void *(std::size_t, std::align_val_t)' is only available on macOS 10.13 or newer
>                      ? operator new(metaType.sizeOf(), std::align_val_t(align))
>                        ^
> ```

@wegank would you like to also take a look at this? (Sorry for the trouble but I really don't have the bandwidth/intention to fix these darwin failures)
