From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop: always wrap with wrapGAppsHook3
Date: Fri, 22 Nov 2024 16:41:35 +0000
Message-ID: <357973.c2494200276@nixpkgs.nixlore.dev>
In-Reply-To: <357973@nixpkgs.nixlore.dev>
References: <357973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357973#issuecomment-2494200276
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean, why tdesktop is treated special here? Shouldn't this be done to Qt,  QGnomePlatform or wrapQtAppsHook instead?
