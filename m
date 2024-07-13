From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: strip signature files from NuGet
Date: Sat, 13 Jul 2024 21:48:39 +0000
Message-ID: <326785.c2227111948@nixpkgs.nixlore.dev>
In-Reply-To: <326785@nixpkgs.nixlore.dev>
References: <326785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326785#issuecomment-2227111948
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` is chugging away at the dotnet-vmr builds now, but on the commit before I refactored to `mkDerivation`, everything went through fine (except for one build, already silently broken on `master`, for which I raised https://github.com/NixOS/nixpkgs/pull/326931).
