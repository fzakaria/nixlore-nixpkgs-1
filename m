From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: improve buildDotnetGlobalTool
Date: Tue, 03 Dec 2024 20:03:14 +0000
Message-ID: <361464.c2515440493@nixpkgs.nixlore.dev>
In-Reply-To: <361464@nixpkgs.nixlore.dev>
References: <361464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361464#issuecomment-2515440493
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Can we actually backport these changes?
> 
> I was going off this:
> 
> https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases
> 
> So the infrastructure and patch version updates should be fine. The minor version updates depend on "Minor versions with new functionality, but no breaking changes", which might need more investigation.

I see, I remember seeing an actual security issue not being backported in another PR but might've been my imagination.
