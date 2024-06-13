From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mcaselector: add missing wrapGAppsHook
Date: Thu, 13 Jun 2024 14:41:30 +0000
Message-ID: <280536.c2165877775@nixpkgs.nixlore.dev>
In-Reply-To: <280536@nixpkgs.nixlore.dev>
References: <280536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280536#issuecomment-2165877775
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Aleksanaa In my case this did not seem to work, I have the same behaviour as Leixb described [here](https://github.com/NixOS/nixpkgs/pull/280536#issuecomment-1894066038). Setting `dontWrapGApps = false;` and removing `''${gappsWrapperArgs[@]}` fixed the issue for me, so I don't believe these are equivalent.

Please cat all files in `$result/bin` in both cases.
