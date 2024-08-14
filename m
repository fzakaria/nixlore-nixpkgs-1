From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nexusmods-app: refactor the unfree variant
Date: Wed, 14 Aug 2024 09:42:13 +0000
Message-ID: <331355.c2288308748@nixpkgs.nixlore.dev>
In-Reply-To: <331355@nixpkgs.nixlore.dev>
References: <331355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331355#issuecomment-2288308748
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm conscious that the nexus team plan to have another release out in a week or so, it'd be nice to get cleanup and refactoring out of the way so that we can refocus on getting the package updated and working.

Other than taking advantage of `finalAttrs` attr fixing that `buildDotnetModule` recently gained support for, how would you recommend we go about addressing the feedback so that we can move forward?

Should I adapt this PR to use `finalAttrs`-style arguments? I guess that may resolve _some_ of @SuperSandro2000's feedback 🤔

@corngood @l0b0 @SuperSandro2000
