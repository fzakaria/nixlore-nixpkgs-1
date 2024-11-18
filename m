From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_jellyfin{,-web}_10.10.1_=E2=86=92_10.10.2?=
Date: Mon, 18 Nov 2024 08:47:04 +0000
Message-ID: <356716.c2482300451@nixpkgs.nixlore.dev>
In-Reply-To: <356716@nixpkgs.nixlore.dev>
References: <356716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356716#issuecomment-2482300451
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While working on the update PR for this package, I've noticed the update script doesn't seem to work smoothly. Perhaps I was using it wrong, but no matter in which order I ran `nix-update -u jellyfin{-web,}`, it didn't seem to work properly. Updating Jellyfin first broke evaluation of `-web` due to an assertion, and updating `-web` didn't seem to work at all, and I had to do it manually. Updating Jellyfin after that for whatever reason skipped updating NuGet deps, and I had to force-push to fix that blunder.
