From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodiPackages.screensaver-asteroids: init at 20.2.0
Date: Mon, 15 Jul 2024 09:25:20 +0000
Message-ID: <326043.r2177222531@nixpkgs.nixlore.dev>
In-Reply-To: <326043@nixpkgs.nixlore.dev>
References: <326043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326043#pullrequestreview-2177222531
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for contributing - we could use some screensavers!

does this work with `kodi-gbm`? i feel like we might need to make some adjustments to our `kodi` packaging to account for things like [this](https://github.com/xbmc/screensaver.asteroids/blob/9f761cb7d5842e61da9c608c9f58067bcb986d89/CMakeLists.txt#L15) for some addons... :thinking:
