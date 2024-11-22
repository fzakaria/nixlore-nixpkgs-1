From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop: always wrap with wrapGAppsHook3
Date: Fri, 22 Nov 2024 17:28:35 +0000
Message-ID: <357973.c2494375053@nixpkgs.nixlore.dev>
In-Reply-To: <357973@nixpkgs.nixlore.dev>
References: <357973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357973#issuecomment-2494375053
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's wrong. The file selector is driven by QFileDialog. If this happens to tdesktop, this should happen to any other Qt application on the same system.

Oh this is on me, I'm forcing qt to use the gtk file selector by setting QT_QPA_PLATFORMTHEME to gtk3.
