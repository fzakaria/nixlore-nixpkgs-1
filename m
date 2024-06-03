From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesen: init at 2.0.0-unstable-2024-12-25
Date: Mon, 03 Jun 2024 22:21:38 +0000
Message-ID: <301666.c2146225801@nixpkgs.nixlore.dev>
In-Reply-To: <301666@nixpkgs.nixlore.dev>
References: <301666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301666#issuecomment-2146225801
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could this be eligible for the unstable updater? https://github.com/NixOS/nixpkgs/blob/master/pkgs/common-updater/unstable-updater.nix

Probably not, since this package needs a generated `deps.nix` file for dotnet packages.
