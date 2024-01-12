From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nginxModules.echo: 0.62 -> 0.63, nginxModules.lua: 0.10.22 -> 0.10.26
Date: Fri, 12 Jan 2024 18:45:23 +0000
Message-ID: <277450.c1889786521@nixpkgs.nixlore.dev>
In-Reply-To: <277450@nixpkgs.nixlore.dev>
References: <277450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277450#issuecomment-1889786521
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, thanks for clarifying, I think I get it.
> 
> Your expectation of a maintainer is that they don't just bump versions, even if those are minor, but also look at the project's release notes. The idea is that this could catch errors that aren't necessarily caught at build time. If the link to the release notes is not attached to the commit, it puts more burden on the reviewer.

Well, active contributors to Nixpkgs are people I expect from a heightened level of quality. Newcomers can get it wrong and forget, etc.

I took code ownership of NGINX in a context where its maintainers were mostly absent, I invited Sandro to help me with this as he was also doing a lot of changes to NGINX, he declined. I find it problematic to be an active contributor & consumer of a subsystem of nixpkgs and not being able to step up for maintenanceship and pushing it to others, but it's fine, everyone has their choices and I won't insist.

Though, I am the code owner of NGINX, this is not a trivial program, a very front facing one, I take it seriously and scrutinize a lot of stuff and am comfortable reading the codebase of NGINX, etc.

I would like the person who declined to share the burden of maintenance with me and is very active in Nixpkgs to at least do more effort to respect my time. That's it, and I am sorry to be aggressive, but sometimes I think it's important to laid down how we feel so that everyone can understand my position here. 

If someone can step up and take over the burden for me and maintain the quality level, that'd be awesome!

> Regarding the PR, isn't the PR title sufficient in this case? It seems like the description would be redundant. I'm not personally convinced that even the big checklist is very useful, so I tend to skip all of this.

The PR title is not sufficient because it's not **Git** metadata, it's **GitHub** metadata, most of the time, in Nixpkgs, GitHub is unusable. We use **Git**. So we need all the relevant metadata in **Git**.

The checklist is a complicated one, I think the checkboxes should be edited and automated incrementally in response to events on the PR, I try to tick them, I try to modify them and adapt the template for my need, sometimes it's also too much mental overload for me. But I think it's very important for some class of changes, this one was a good example where the effort could have been made to tick tick at least simple stuff.
