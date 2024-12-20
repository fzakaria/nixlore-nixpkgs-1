From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: .NET 6/7 are EOL
Date: Fri, 20 Dec 2024 13:07:42 +0000
Message-ID: <326335.c2556971342@nixpkgs.nixlore.dev>
In-Reply-To: <326335@nixpkgs.nixlore.dev>
References: <326335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326335#issuecomment-2556971342
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hmm, any idea what could've happened to roslyn-ls In the past week?
> In my flake that uses it I've removed insecurePackages (dotnet 6 and 7 because my PR got merged) 

Your PR did not remove the dependency on .NET 6, it's still in there, even though only `packages` and `targetingPackages` are being used, those are also insecure.
That's why it's still (or should be) as pending on the list.
