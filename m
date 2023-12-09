From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainer-list: fix data published without consent
Date: Sat, 09 Dec 2023 23:33:54 +0000
Message-ID: <273146.c1848780888@nixpkgs.nixlore.dev>
In-Reply-To: <273146@nixpkgs.nixlore.dev>
References: <273146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273146#issuecomment-1848780888
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Well, I would argue that we would rather go without an introduction of a package or a NixOS module or a NixOS test that is maintained with insufficient data to reach out to folks. Sending contributions without being in the maintainer-list is completely fine in general. But introducing things is not a gift, it is a responsibility.
> 
> This is why it is mandatory to provide _one_ means of communication, be it Matrix, E-mail or GitHub. Personally, I've dealt with plenty of packages where whoever is listed as maintainer _and_ has a GitHub handle published does not react at all. I don't see why this would be better than providing whatever means of communication over which the maintainer is comfortable to be reached.

Right, but that seems to express a preference and the example about how maintainers can be unresponsive is orthogonal, maintainers can provide any means of communication and be unresponsive at all of them, unfortunately.

Nonetheless, GitHub is special compared to the other information in the sense that it is used by automation to perform actions, e.g. https://github.com/NixOS/ofborg/blob/de415d372959b7e6fc6b2f6c95f0c21e5010348d/ofborg/src/maintainers.nix#L80.

> Regarding the gift vs. responsibility: Providing code for an existing package is also a responsibility, and in my experience is common that people will get in contact about that code. Still, no one asks you to enter yourself in the maintainer list when providing code for an existing package. When adding a package, people do so.

Well, it all depends on the code for an existing package. Maintainers ought to not accept code they are not comfortable with, if necessary, they may invite the contributor to join the maintainer team to maintain it with them. For sure, plenty of people may do what you describe but my point is really about the clear boundary on adding something vs. adding something to existing entities.

> In the end, for many of us this is a volunteer effort, and publishing contact data of contributors won't help against them having no time for contributing anymore in the future. Neither does pressuring them to "consent" to providing contact data.

Sure, as it is for me. I still have trouble to grasp the importance of protecting contact data that you use to contribute (and I do have GDPR expertise but I am not really interested into continuing further this open conflict). Nonetheless, what matters to me is that volunteers are free to disappear from day to another but it's equally important to provide the right tools for the people who will take up their work in their stead not knowing if they disappeared for 3 months or 6 months or more. Otherwise, this will just push for more aggressive actions and heightened quality standards in Nixpkgs because it's not very nice for the remaining volunteers to be responsible to deal with the leftovers of the ones who stopped contributing while asking them to keep the contributions in.

I don't want to pressure you into consenting to provide any consent data or anything. This is a social project and there's a social dimension, I wish we had better tools to collaborate safely, "anonymously", etc. Regrettably, there's also a tension between those goals and security and ease of use.

I just hope this make it clearer that this is not a bullying attempt, we just want to make it easier for everyone here to work with everyone here. If those demands are too constrained, I fear this will create further friction in other parts of the project.
