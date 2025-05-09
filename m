From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocmPackages_5: remove
Date: Fri, 09 May 2025 19:21:47 +0000
Message-ID: <378226.c2867675278@nixpkgs.nixlore.dev>
In-Reply-To: <378226@nixpkgs.nixlore.dev>
References: <378226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378226#issuecomment-2867675278
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LunNova  @GZGavinZhao @Flakebi do you think we can go through with this now ahead of the release branch-off?

@ConnorBaker what does this mean for magma, is it ok for us to do this?
Does this look good to you 3b0c1f2dd693e8fba2f47c7c2b079dcd7f8d1405? I could also just leave it out.

I also took care of those remaining references to `rocmPackages_5` this time, there are none left if I remove the ones in magma.

EDIT: I hope it's OK I mentioned all of you, I think a few people already reacted positively to this PR in general, so I think someone from the ROCm side taking a look and someone who knows about magma, ideally a maintainer, should be fine.
