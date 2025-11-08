From: "nanoyaki" <nanoyaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor; suwayomi-webui: init at 20251230.01
Date: Sat, 08 Nov 2025 10:11:09 +0000
Message-ID: <404187.c3506369698@nixpkgs.nixlore.dev>
In-Reply-To: <404187@nixpkgs.nixlore.dev>
References: <404187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404187#issuecomment-3506369698
X-GitHub-Login: nanoyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally fixed the config issue. For some reason the `parseResource()` method on the `ConfigFactory` class does not behave like it should. I changed it to load the files from `$out/share/suwayomi-server` instead. It creates and migrates the files like it's supposed to now.
