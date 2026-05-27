From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: services.netbox.plugins
Date: Wed, 27 May 2026 00:31:49 +0000
Message-ID: <261522.c4550200408@nixpkgs.nixlore.dev>
In-Reply-To: <261522@nixpkgs.nixlore.dev>
References: <261522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261522#issuecomment-4550200408
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you think about adding options to the netbox module to add plugins in a declarative manner

I think the idea is neat but I'm not too sure about the maintenance side here. It would require either plugin authors or the netbox maintainers to keep somewhat up to date with the incompatibilities. This is not a particular hard task but requires attention and to some extent testing if we want to provide a reliable UX.

---

I could not find a note about your example plugins being incompatible with each other in their documentation at first glance. So presumably this would be dependent on a plugin maintainer knowing about this from experience/testing/bug reports.

If the plugins become compatible with each other in the future, then a maintainer likely won't know about it directly however. This could inconvenience a user later when they want to use both and are blocked by the assertion. This example is a bit contrived though and I'm likely overestimating the effort required and/or actual usage of this.

I personally haven't really encountered incompatible plugins, only some that just didn't work anymore on newer NetBox versions (which NetBox is addressing itself these days).
