From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma Addons: org.kde.plasma.webbrowser cant find QtWebEngine
Date: Thu, 14 Nov 2024 16:33:48 +0000
Message-ID: <355933.c2476887377@nixpkgs.nixlore.dev>
In-Reply-To: <355933@nixpkgs.nixlore.dev>
References: <355933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355933#issuecomment-2476887377
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is unfortunately difficult to make work the way we have Qt things set up right now. You can add `qt6.qtwebengine` to your `environment.systemPackages` as a workaround.
