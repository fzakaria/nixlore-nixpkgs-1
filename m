From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Fri, 23 Feb 2024 06:20:46 +0000
Message-ID: <286522.c1960789706@nixpkgs.nixlore.dev>
In-Reply-To: <286522@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#issuecomment-1960789706
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sounds like Vivaldi is missing wrapQtAppsHook. If it was working with Plasma 5 but doesn't anymore with Plasma 6, it might indicate that Chromium code is aware of Plasma 6 and tries to use Qt 6 on it but apparently Vivaldi is wrapped with qt5's wrapQtAppsHook?
