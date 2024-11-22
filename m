From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop: always wrap with wrapGAppsHook3
Date: Fri, 22 Nov 2024 20:38:39 +0000
Message-ID: <357973.c2494757196@nixpkgs.nixlore.dev>
In-Reply-To: <357973@nixpkgs.nixlore.dev>
References: <357973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357973#issuecomment-2494757196
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I mean, why tdesktop is treated special here?

It is not, other Qt apps are getting this treatment as well. Probably because it is not clear how to fix this properly so this hack tends spread.

> Shouldn't this be done to Qt, QGnomePlatform or wrapQtAppsHook instead?

:woman_shrugging:
