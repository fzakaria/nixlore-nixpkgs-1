From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainer-list: fix data published without consent
Date: Fri, 15 Dec 2023 15:46:27 +0000
Message-ID: <273146.c1858088510@nixpkgs.nixlore.dev>
In-Reply-To: <273146@nixpkgs.nixlore.dev>
References: <273146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273146#issuecomment-1858088510
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for bringing this up. From my understanding, using GitHub handles on GitHub generally fits the legitimate and compatible purposes criteria of the data. This isn't very dissimilar to @mentioning somebody in a commit message, or commenting a piece of code with a reference to a GitHub handle as a source of inspiration.
>

Thanks for the analogy attempt. Please note that I never objected against people using the `@mention` functionality, this is also what already happens. Still, you didn't provide a position regarding the purpose limitation issue I brought up. Just because someone participates in typical social-media-like interaction patterns does not implicate agreement to mine `@mention`-able handles and to aggregate them with other personally identifying information in order to facilitate _automated_ processing as done e.g. by `ofborg`. There are social media servers which do even explicitly forbid mining of the data published there. I don't think explicit forbidding would be required here, considering that GitHub provided an exhaustive list of to-be-expected usage of the provided data.

Furthermore, even if your analogy would be fully agreeable regarding GitHub handles, it could not possibly serve as a justification for the processing and aggregation of GitHub IDs. This affects the effectiveness of EU-based participants' right to erasure. If a participant would at some point want to pull off his connection with the Nix* community, he might want to give up package maintainership ad change his GitHub handle. But if he is forced to have his GitHub ID stored forever, he would be forced to delete his GitHub account and re-register.

Considering that despite me asking about it multiple times, no one seems to be willing and/or able to provide me with a position regarding the purpose limitation issue I brought up, and furthermore considering the obvious danger of re-offending (https://github.com/NixOS/nixpkgs/pull/273220 - still ongoing attempt to pressure users to accept the offense by threatening with reduced participation, https://github.com/NixOS/nixpkgs/pull/178656 - similar offense not even partially rectified until now, https://github.com/NixOS/nixpkgs/pull/273137 - still ongoing attempt to publish the offending data on a different branch expected to reach more end users), I would think that it may save all of us time if I delegated the assessment of the relevance in context of the GDPR to an external entity. A possibility would be asking GitHub as they should be able to provide a position on whether their previously cited "License Grant to Other Users" encompasses the mining, storage and aggregation of user handles and IDs and their usage for the automated system `ofborg`. They are required by law to answer enquiries regarding redistribution of personal data to other legal entities. Another possibility would be the responsible data protection agency according to the GDPR, which would also be able to assess the processing by Nix* itself. This way we can avoid writing back and forth without any progress. Do you agree?

In case it will be required in the process, I assume that the postal address where the responsible NixOS Foundation will be able to receive enquiries would be:

Hogeweide 346
3544PW Utrecht
Netherlands

Is this correct?

> Nevertheless, I understand that you had initial expectations to be able to participate in the project without needing a GitHub account. You were led to believe it was possible due to the current shape of the shema, and conversation with nlewo in your original PR. And this expectation got broken in this PR. It seems that this is the central piece of your disagreement. Any attempt to fix the schema to match reality is then subsequently seen by you as an attempt to lock you out. Am I correct?

This doesn't actually belong here (PR regarding fixing a GDPR violation), but in case it helps:

It seems fairly stretched to talk about "matching reality" considering that there were already two PRs (https://github.com/NixOS/nixpkgs/pull/178656, https://github.com/NixOS/nixpkgs/pull/272199) found where the authors doctored the maintainer list and thus created an impression of what you called "reality" here. The way how the maintainer entries were created initially shows what's actually reality. Therefore, it's merely an euphemism to call changing the schema to match the doctored maintainer list "fixing the schema to match reality". If we want to come to a consensus, we should avoid euphemisms and properly distinguish between fixes (e.g. https://github.com/NixOS/ofborg/pull/665) and offenses (e.g. https://github.com/NixOS/nixpkgs/pull/272199).

Indeed I think that there was the reasonable and legitimate expectation for me and the other at least 40 affected maintainers (only taking into account https://github.com/NixOS/nixpkgs/pull/272199 and https://github.com/NixOS/nixpkgs/pull/178656) to expect that there is no requirement for having a GitHub account or linking it somewhere. This becomes obvious not only because of the data schema (being like this for years, apart from e-mail becoming optional at some point) and the communication with one user. The documentation also explicitly contains an example workflow containing a maintainer without a linked GitHub account (see https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md?plain=1#L83). Whether GitHub could be made mandatory has also been discussed before and it was decided against it (see https://github.com/NixOS/nixpkgs/pull/209165#discussion_r1062933943). Contribution without a GitHub account has been positively discussed on Discourse (https://discourse.nixos.org/t/contribute-without-a-github-account/25007/2). So there was no reason for contributors to expect something else than the schema documentation being correct. On the top of that, the community web site explicitly states the RFC process as a mechanism to create confidence in the community about the direction in which the ecosystem is evolving (see https://nixos.org/community/index.html). So these few users pushing aggressively to circumvent the RFC process here can hardly be seen as something else than a direct attack on this confidence in which community members want to trust.

However, I do not consider any attempt to evolve the schema as a lockout attempt. It also depends on how it is done. In this case, as mentioned above the RFC process is being circumvented, questions about the actual beneficial impact of the intended change are being ignored, as well as non-excluding technical solutions for identified difficulties with the current schema. Taking all this into account, this does indeed look less like an attempt to actually improve something, and more like an attempt to persistently lock me and the other 40 maintainers out. But trying to generalize this to "any attempt" for something is besides the point.

In this case and for me personally, it goes further. Since the web site created the impression of this being a community-driven project that includes its participants in its evolution (now seemingly disproved), I did not only contribute time, but I also endorsed the usage of Nix* products to individuals and organizations I work with, and recently applied for public funding of an envisioned improvement for Nixpkgs I plan to implement. For any other open source project, this would be considered a situation of mutual benefit. But other open source projects also don't act by creating the impression that contributing is welcome, only to pull a stunt like seen here.
