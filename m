From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: sonarr-bin
Date: Mon, 13 Jan 2025 00:59:08 +0000
Message-ID: <373246.c2586007975@nixpkgs.nixlore.dev>
In-Reply-To: <373246@nixpkgs.nixlore.dev>
References: <373246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373246#issuecomment-2586007975
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sonarr uses the Dotnet SDK in version 6.0.428, which is marked insecure, because it has reached EOL. This is the reason why hydra does not build it.

Current versions would be 8.0 (LTS) or 9.0 (latest): https://endoflife.date/dotnet

Upstream PR is https://github.com/Sonarr/Sonarr/pull/7443
