From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tone: 0.1.5 -> 0.2.3
Date: Fri, 13 Dec 2024 20:34:16 +0000
Message-ID: <364325.rc1884513578@nixpkgs.nixlore.dev>
In-Reply-To: <364325.rc1884381939@nixpkgs.nixlore.dev>
References: <364325@nixpkgs.nixlore.dev> <364325.rc1884381939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364325#discussion_r1884513578
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tone/package.nix b/pkgs/by-name/to/tone/package.nix
> @@ -22,12 +29,18 @@ buildDotnetModule rec {
>    dotnet-sdk = dotnetCorePackages.sdk_6_0;

Yeah, I tried updating it to 8 but that definitely doesn't work. I'm not sure what I'd need to patch exactly, as I'm not familiar with C#, but I can open an issue upstream
