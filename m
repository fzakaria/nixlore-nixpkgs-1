From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zulu25: init at 25.0.0-beta.34
Date: Tue, 01 Jul 2025 02:59:51 +0000
Message-ID: <421377.c3021568251@nixpkgs.nixlore.dev>
In-Reply-To: <421377@nixpkgs.nixlore.dev>
References: <421377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421377#issuecomment-3021568251
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that `aarch64-darwin` is unavailable because for some reason the current version of 25 EA for `aarch64-darwin` is only available as a `.zip`, whereas the other 3 arch-os pairs successfully use `.tar.gz`.

See: https://www.azul.com/downloads/?version=java-25-ea&os=macos&package=jdk#zulu
