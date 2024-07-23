From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] digikam: modernize, update, and use Qt 6; libsForQt5.libqtav: drop
Date: Tue, 23 Jul 2024 19:07:15 +0000
Message-ID: <329470.c2246067782@nixpkgs.nixlore.dev>
In-Reply-To: <329470@nixpkgs.nixlore.dev>
References: <329470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329470#issuecomment-2246067782
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I don’t quite understand since `strictDeps` is still on here and it builds fine. Is it because the build files can themselves call back into `cmake`? I know that CMake is kind of broken with `strictDeps` anyway, although I think in ways unrelated to this.
