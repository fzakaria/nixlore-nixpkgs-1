From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotatogram-desktop: switch to qt5 build
Date: Thu, 24 Oct 2024 21:26:55 +0000
Message-ID: <350831.c2436366669@nixpkgs.nixlore.dev>
In-Reply-To: <350831@nixpkgs.nixlore.dev>
References: <350831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350831#issuecomment-2436366669
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, seem to work just fine. I'm even surprised that just replacing `kdePackages` with `libsForQt5` is enough to run with Qt 5 (I was expecting some libraries to be named differently).

Result of `nixpkgs-review pr 350831` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- kotatogram-desktop
- kotatogram-desktop-with-webkit
