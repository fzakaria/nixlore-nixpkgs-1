From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dotnet: June 2025 releases
Date: Fri, 13 Jun 2025 13:05:45 +0000
Message-ID: <415968.rc2145053339@nixpkgs.nixlore.dev>
In-Reply-To: <415968.rc2142680044@nixpkgs.nixlore.dev>
References: <415968@nixpkgs.nixlore.dev> <415968.rc2142680044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415968#discussion_r2145053339
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/10/deps.json b/pkgs/development/compilers/dotnet/10/deps.json

Turns out they moved the package cache _again_, so now it's in three different places in 8/9/10.

I've got it fixed anyway, and there are still valid nuget deps in 10.
