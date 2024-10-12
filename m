From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dotnet: october 2024 releases
Date: Sat, 12 Oct 2024 18:25:49 +0000
Message-ID: <348077.c2408652096@nixpkgs.nixlore.dev>
In-Reply-To: <348077@nixpkgs.nixlore.dev>
References: <348077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348077#issuecomment-2408652096
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~@corngood do you know if this update fixes the issue mentioned on https://github.com/NixOS/nixpkgs/pull/342299#issuecomment-2378263002?~~

~~I was able to make a minimal reproduction by doing `dotnet new classlib` and changing `<TargetFramework>net9.0</TargetFramework>` to `<TargetFrameworks>netstandard2.0;netstandard2.1</TargetFrameworks>`.~~

Seems it fixed itself somehow, nevermind.
