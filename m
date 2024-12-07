From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uiua: refactor to support multiple versions, uiua-unstable: init at 0.14.0-dev.6
Date: Sat, 07 Dec 2024 22:14:52 +0000
Message-ID: <362649.c2525326511@nixpkgs.nixlore.dev>
In-Reply-To: <362649@nixpkgs.nixlore.dev>
References: <362649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362649#issuecomment-2525326511
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opened a different PR that uses a different pattern to support multiversion: https://github.com/NixOS/nixpkgs/pull/362951

I personally like that pattern more, since it keeps the main logic in `package.nix` and only has one entrypoint (`package.nix`).
