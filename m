From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rofi plugins and rofi-wayland
Date: Sun, 23 Jun 2024 11:20:08 +0000
Message-ID: <265122.c2184949286@nixpkgs.nixlore.dev>
In-Reply-To: <265122@nixpkgs.nixlore.dev>
References: <265122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265122#issuecomment-2184949286
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @justinlovinger am I just using your package wrong or something? Only way I could get it working nicely, at least should be documented somewhere or something idk

That is correct. `rofimoji` differentiates between Wayland-clipboard support and Wayland-rofi support, so we do too.

Actually, now that `rofimoji` supports many different selectors, there is an argument to be made for not wrapping `rofi` with the binary and instead relying on selectors in your environment.
