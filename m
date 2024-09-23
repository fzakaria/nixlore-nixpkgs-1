From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] dotnet: infrastructure improvements
Date: Mon, 23 Sep 2024 14:17:22 +0000
Message-ID: <336824.c2368416739@nixpkgs.nixlore.dev>
In-Reply-To: <336824@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824#issuecomment-2368416739
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 the runtime should use only `dotnet-setup-hook`, and not `dotnet-sdk-setup-hook`.  I also wouldn't expect it to be a runtime dependency of a package built with the sdk.  I'll have to take a look at what's going on. 

Edit: oh, I see, it's `nuget-package-hook`
