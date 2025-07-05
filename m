From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.kdenlive: add missing gtk3 gsettings-schemas
Date: Sat, 05 Jul 2025 23:42:28 +0000
Message-ID: <422809.c3040454275@nixpkgs.nixlore.dev>
In-Reply-To: <422809@nixpkgs.nixlore.dev>
References: <422809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422809#issuecomment-3040454275
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not kdenlive but whatever is causing Qt to use GTK on your system. Any Qt app will use gsettings-desktop-schemas on your system while not using on pure Qt systems so this solution is likely incorrect.
