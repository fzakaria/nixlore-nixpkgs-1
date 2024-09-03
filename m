From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openmw: fix missing collada model file parsing
Date: Tue, 03 Sep 2024 06:01:26 +0000
Message-ID: <339058.c2325667225@nixpkgs.nixlore.dev>
In-Reply-To: <339058@nixpkgs.nixlore.dev>
References: <339058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339058#issuecomment-2325667225
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It have the same soname? Haven't checked, but it didn't seems to compile (will take a quick look, but didn't produced the dae OSG plugin). And the change to OSG OpenMW's fork is to fix some bugs mostly related to Collada too. I've done some test, and it seems to work well (both the example suite and vanilla).

(thought OpenMW lack a test suite, so it's not that expamsive)

3 sept. 2024 07:57:09 K900 ***@***.***>:

> 
> It does provide the same soname, but I guess that's not enough then? If that's the case, mea culpa. However: are all of these changes actually necessary for it to work? I feel like the changes to openmw itself may be unrelated?
> 
> —
> Reply to this email directly, view it on GitHub[https://github.com/NixOS/nixpkgs/pull/339058#issuecomment-2325660010], or unsubscribe[https://github.com/notifications/unsubscribe-auth/AFMKJZAEKLMIOYZUHF7SHNLZUVFMXAVCNFSM6AAAAABNQVQVHGVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDGMRVGY3DAMBRGA].
> You are receiving this because you authored the thread.
>
