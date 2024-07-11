From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk_7: mark as insecure due to support ending
Date: Thu, 11 Jul 2024 06:39:00 +0000
Message-ID: <326218.c2222148648@nixpkgs.nixlore.dev>
In-Reply-To: <326218@nixpkgs.nixlore.dev>
References: <326218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326218#issuecomment-2222148648
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood I expect we will handle this the same as the .NET Core 3.1 deprecation:

1. Some packages will build fine with a newer SDK regardless of what is declared
2. Some will have updates upstream we'll need to package
3. Some will require patching either upstream or in nixpkgs

I think it took us about 6 months to fully resolve the .NET Core 3.1 list of dependent packages.
