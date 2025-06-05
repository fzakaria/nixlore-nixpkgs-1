From: "gi0baro" <gi0baro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.granian: don't force a custom allocator
Date: Thu, 05 Jun 2025 17:27:21 +0000
Message-ID: <414234.c2945384388@nixpkgs.nixlore.dev>
In-Reply-To: <414234@nixpkgs.nixlore.dev>
References: <414234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414234#issuecomment-2945384388
X-GitHub-Login: gi0baro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Honestly forcing a global allocator at library level will never be a good idea, for any reason.

Granian maintainer here. I'm not a big fan of _never_/_always_ takes.
There are valid reasons behind the choice of using custom allocators in Granian, those are not there just because *it was fun*.
I could make a similar take saying "honestly patching whatever piece of sw 'cause your build process is broken will never be a good idea" but that won't be much productive, am I right?
Given the wheels produced by Granian build process work on any manylinux x86 target, I would just say IMHO the way to fix this should be to just copy the build process you can find in the CI code in the Granian repo. But also, I'm not a nix expert, so I will just stay out of this.
