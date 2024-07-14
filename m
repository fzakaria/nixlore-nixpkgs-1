From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: strip signature files from NuGet
Date: Sun, 14 Jul 2024 20:26:40 +0000
Message-ID: <326785.r2176711566@nixpkgs.nixlore.dev>
In-Reply-To: <326785@nixpkgs.nixlore.dev>
References: <326785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326785#pullrequestreview-2176711566
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Not sure if `runCommand` is more appropriate here instead of `stdenvNoCC.mkDerivation` (we don’t really need _phases_ for running `zip` command), but otherwise LGTM.

Reviewed-by: tie <tie@users.noreply.github.com>
