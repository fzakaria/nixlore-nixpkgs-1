From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Revert "{citra,yuzuPackages}: remove package"
Date: Thu, 14 Mar 2024 05:29:49 +0000
Message-ID: <295587.c1996557342@nixpkgs.nixlore.dev>
In-Reply-To: <295587@nixpkgs.nixlore.dev>
References: <295587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295587#issuecomment-1996557342
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the worst case, it would be an argument for keeping it at Unstable until the next cycle or next merging with Staging.

Staging cycles bear no significance for keeping or not keeping packages. Their one and only purpose is to group large rebuilds.

> Oh I have fond memories" is not a reason to keep the code until the end of times - as it is clearly the intention of OP

Please take your false dichotomies elsewhere and don't lay words in my mouth.

Only concerns the person I'm responding to
I've had less than great interactions with you in particular before and you're really close to getting a report to the mod team handed in about you because this is not how I wish to be treated in this community.
I'd rather not have to do that and find a way to be nice to each other instead. Please watch it. **I do not appreciate trolling.**

> Like, huh, the dreadful Python 2?
> Like, huh, that thread from 2022 about removing unmaintained software? #157959

I do not see what python2 has to do with this?

Yuzu does not depend on python2 in any way that I'm aware of.

> Tell this to those who marked Python2 as insecure.

Sorry, I missed a word in the sentence: "Why would we not *attempt* to patch security bugs when they're discovered?"

It was attempted for python2. Python2 was marked insecure because it remained insecure despite attempts, with reasonable notice and attempted alternatives.

Its case is not at all comparable to this one however as it's a *very* core library rather than a leaf package. Though I'd still mark yuzu as insecure if a security issue was to be found at some point in the future that we would not be able to patch around.

> Up to which point updating patches does not become acting like an upstream maintainer?

I'd draw the line at developing new features related to the core of its purpose. Patching things to be compatible or secure is historically well within the domain of distros.

I don't see any merit discussing the philosophy of when someone is considered an upstream maintainer in this context.

> 2\. We are not the only package manager in this planet. Keeping an inside fork fork of a software otherwise not related to the main activity of Nixpkgs defats its purpose.
>         What if AUR wants to package Yuzu? They should rely on our caches and patches?

I know the merits of upstream sources full and well. I too would prefer a stable and active Yuzu upstream. We do not need to discuss this.

> 1. There is a huge difference between patching a software to make it run on NixOS because of our particular concerns (like, say, reproducibility), and patching a software to keeping it up-to-date.

Okay, point still stands. A quick ripgrep reveals 313 instances of `pythonRelaxDepsHook` to patch software to "keep up to date" with our newer deps. I believe many more instances of that exist done manually.

That's about the extent of "keeping up to date" we'd need to do for yuzu. (Note that this is an exclusive "we", you or anyone else uninterested in yuzu is not obliged in any way to touch yuzu in any way.)

> We regularly offer general-purpose patches to upstream projects. We did it less than a week ago with [Jasper](https://github.com/NixOS/nixpkgs/pull/294994).

I advocate for that too. Don't see how that applies here in any way as upstream is quite obviously dead.

> Keeping such general-purpose patches around the code is not what we usually do in Nixpkgs.

If by "general-purpose patches" you mean compatibility and security patches then that is a false statement. We have plenty of those in-tree.
If not, I don't see why you'd mention this because patches other than compatibility and security were not up to discussion before.

> Nonetheless, you suggest us the Nixpkgs ecosystem keep it indefinitely.

I do not.

> Minor burden? Are you seriously saying that keeping a C++ project that tries to emulate a computer system via a truckload of reverse engineering is "a minor burden"?

I'm not too familiar with its packaging but I've seen far worse. You're missing the point entirely here though because this is about it not being a burden for maintainers of dependencies, not the package's maintainers.

> Maybe Pentagon being invaded because of this security bug will make you start to thinking about maybe re-reverting this PR?

Please make serious arguments. I do not appreciate trolling.

> "Not caring about code that the upstream is gone" helps a lot.

If you're not interested in yuzu, feel free to ignore it. Nobody is asking you to maintain yuzu in any way whatsoever.

If you happened to be a maintainer of a dep of yuzu (correct me if I'm wrong here but I don't believe you are), the absolute most you could be expected to do for a reverse dependency such as yuzu is to notify their package maintainers should their package break because of an update you did and allow them a little time to find a solution. Just like any other "significant" (as in: people care about and has active maintainers) reverse dependency.

> With one hand, you argue about not keeping the package at its first miscompilation, while with the other hand you suggest to keep patching it indefinitely?

I do not argue for either of those.

> It does not have (upstream) maintainers. Have you read the news?

Please note the difference between upstream maintainers and package maintainers.

I have not explicitly stated it because I thought it was obvious but at no point did I mean "upstream maintainers" when I said "maintainers". Upstream maintainers practically do not exist for the time being.

> Your purpose, from what you wrote, is not merely reverting a premature PR, but keeping yuzu (citra? who cares?) forever.

Ah yes of course, you know that so much better than me. Lol.
