From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] qt6.wrapQtAppsHook: add qtbase and qtwayland to propagatedBuildInputs
Date: Thu, 21 Mar 2024 04:39:09 +0000
Message-ID: <269674.c2011204092@nixpkgs.nixlore.dev>
In-Reply-To: <269674@nixpkgs.nixlore.dev>
References: <269674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269674#issuecomment-2011204092
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     3. qt5.wrapQtAppsHook always propagate qtwayland in linux，maybe we should add `qt5.wrapQtClisHook`

This should not matter, because it just happens that there is no qtwayland in qtbase, but logically there should be.
