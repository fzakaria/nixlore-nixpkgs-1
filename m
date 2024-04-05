From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuget-to-nix: Add support for nuget.config
Date: Fri, 05 Apr 2024 18:25:43 +0000
Message-ID: <296134.c2040392929@nixpkgs.nixlore.dev>
In-Reply-To: <296134@nixpkgs.nixlore.dev>
References: <296134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296134#issuecomment-2040392929
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> haha, I guess that's a good feature.

even got an email about it 

So my current guess is that the project had a `global.json` conflicting with dotnet version of `nuget-to-nix`, so I had to run it from a different directory and thus my `nuget.config` was not picked up by the tool and any package from non-standard feed had an empty hash. Which proves a point of @GGG-KILLER that this is a wrong fix for a wrong problem. 

If this change is still desired I can fix any review issues and re-open PR, but for now I keep it as a draft. 

Thanks everyone for your time!
