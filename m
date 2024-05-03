From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mixxx: add wrapGAppsHook3 to fix file dialog
Date: Fri, 03 May 2024 15:51:40 +0000
Message-ID: <308757.r2038454386@nixpkgs.nixlore.dev>
In-Reply-To: <308757@nixpkgs.nixlore.dev>
References: <308757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308757#pullrequestreview-2038454386
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please use `dontWrapGApps = true` and append `${gappsWrapperArgs[@]}` to `qtWrapperArgs` in `preFixup`. Also you should use `wrapGAppsHook3` from now on (this is changed in last staging-next)
