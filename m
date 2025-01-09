From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limo: set withUnrar to false by default
Date: Thu, 09 Jan 2025 17:16:11 +0000
Message-ID: <372418.c2580853564@nixpkgs.nixlore.dev>
In-Reply-To: <372418@nixpkgs.nixlore.dev>
References: <372418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372418#issuecomment-2580853564
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For nexusmods-app, we added an `nexusmods-app-unfree = nexusmods-app.override { withUnrar = true; }` to `all-packages.nix` for convenience.

Although this isn't strictly necessary, as most users should be capable of overriding a package arg.
