From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: polymc
Date: Wed, 18 Dec 2024 17:56:25 +0000
Message-ID: <365781.c2551946879@nixpkgs.nixlore.dev>
In-Reply-To: <365781@nixpkgs.nixlore.dev>
References: <365781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365781#issuecomment-2551946879
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@djacu Users who open package requests to nixpkgs should have to build a case. The burden of acknowledging whether its inclusion is appropriate shouldn't solely fall onto nixpkgs maintainers. I was asking for more information on what these technical advantages of PolyMC were because I'm not a user of PolyMC and I wouldn't know. I'm not accusing the original author of any ill-will and I asked knowing that the NixOS steering community would talk it over themselves. 

I'm, in fact, interested in hearing technical arguments being brought up, not denying discussion to even take place. 

It was ultimately a good thing because one of the features that PolyMC provides is non-Mojang account authentication, which has been rejected by both [Prismlauncher maintainers](https://github.com/PrismLauncher/PrismLauncher/pull/543) and [nixpkgs maintainers](https://github.com/NixOS/nixpkgs/pull/313011#pullrequestreview-2065269956) for its risk in breaking Minecraft's EULA.  If you want your technical/security reason, you get one by asking. 

>  They do not need to open issues or submit PRs to Prismlauncher to satisfy you or anyone else. It is their choice for what software they use.

Now we know one of the possible reasons why, and it's because Prismlauncher doesn't wish to support the feature mentioned before, therefore opening a PR for that feature in Prism is fruitless and requires a separate package.

It's also nixpkgs choice to not include packages that don't follow the communities' standards. 

> Anyone who is curious can see the history of the project and decide for themselves.

PolyMC is interested in burying that part of its history and not taking accountability. This line of thought only works if all parties come to a equal consensus on what transpired but PolyMC is interested in their own narrative rather than confronting the very public CoC removal commit that was part of what led to Prismlauncher. Creating a safe environment for contributors is a security concern because not having one is a risk to the safety of users as well as the risk for unchecked harmful behavior to occur. How does one account for bad behavior if none of the contributors had agreed to a baseline standard of communication? Or in this case, people had agreed and it was unceremoniously broken with no transparency? 

Now before you or anyone else brings up "Package 'foo' in nixpkgs also violates these rules/discussions" (I've seen this argument in other PRs), that can also be true and wouldn't make PolyMC's inclusion automatically valid.

-----

@0n 

> No actual remaining users want it back

Imo if you're claiming that the users of PolyMC approve of the CoC removal as it was done, that only gives more credence to not include it within nixpkgs. If a CoC is considered harmful to a project then that says more about the state of that project than anything. 

Minecraft is also a social game played by people of all age-ranges and backgrounds. I believe PolyMC does have a responsibility to make sure those users are protected by at least a baseline standard (which is what a CoC is). 

> I trust Lenny every day by using PolyMC...

I'm only interested in technical/security discussions, not whether you personally think Lenny is a good person that can be trusted now or that enough time has passed. To reiterate, a CoC was erased unilaterally by the lead maintainer with ill-intent to purge those who didn't belong in the PolyMC community (which includes groups that nixpkgs holds itself to protect). 

I argue that PolyMC either knows that this decision was harmful (and is burying it) and/or they believe this decision was still justified and stand by it. The former outs them as untrustworthy, the latter as unsafe to the nixpkgs community unless they actually confront it.
