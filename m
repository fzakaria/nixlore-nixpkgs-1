From: "tris203" <tris203@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: rzls
Date: Wed, 01 Jan 2025 15:21:13 +0000
Message-ID: <369979.c2567048685@nixpkgs.nixlore.dev>
In-Reply-To: <369979@nixpkgs.nixlore.dev>
References: <369979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369979#issuecomment-2567048685
X-GitHub-Login: tris203
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have looked at packaging it similarly too `roslyn-ls` here: https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/ro/roslyn-ls

but it appears that the razor repo doesn't tag releases in the same way and that the release info is available from the nuget feed here:

https://feeds.dev.azure.com/azure-public/vside/_apis/packaging/Feeds/msft_consumption/packages/577084ea-e5be-4fad-951b-00d0b05fb170?api-version=7.2-preview.1

Is there a simple way to package a Nuget package from a private feed?
