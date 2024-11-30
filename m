From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-manager: 4.1.0 -> 5.0.0
Date: Sat, 30 Nov 2024 09:04:20 +0000
Message-ID: <359479.c2508894361@nixpkgs.nixlore.dev>
In-Reply-To: <359479@nixpkgs.nixlore.dev>
References: <359479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359479#issuecomment-2508894361
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't feel comfortable backporting this to 24.05 since it is a major version bump and the build system was changed.

It's only a major version bump if the project uses SemVer, otherwise it's just some number that got increased. I'm not sure how the build systems is involved in the backporting decision other than if it builds or not?

> The changelog doesn't seem to mention any other breaking changes though.

That observation lead my to add the backporting labels in the first place.
