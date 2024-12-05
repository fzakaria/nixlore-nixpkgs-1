From: "zoriya" <zoriya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [Backport release-24.11] dotnet: improve buildDotnetGlobalTool
Date: Thu, 05 Dec 2024 14:34:19 +0000
Message-ID: <362087.r2481888734@nixpkgs.nixlore.dev>
In-Reply-To: <362087@nixpkgs.nixlore.dev>
References: <362087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362087#pullrequestreview-2481888734
X-GitHub-Login: zoriya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

it's fine for csharpier, the only changes are bug fixes, new dotnet versions support & removing support for old runtime (since dotnet tools contains the runtime in nix we don't really care).

Reviewed-by: zoriya <zoriya@users.noreply.github.com>
