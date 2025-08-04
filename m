From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gyb: crashes on startup, complains about missing python module
Date: Mon, 04 Aug 2025 03:08:17 +0000
Message-ID: <329225.c3148995060@nixpkgs.nixlore.dev>
In-Reply-To: <329225@nixpkgs.nixlore.dev>
References: <329225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329225#issuecomment-3148995060
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah it runs OK via `nix run nixpkgs#gyb -- --version`, and when running a backup if you specify the config folder as @brookst mentioned so I think there's nothing to do here.
