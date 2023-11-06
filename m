From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] slimserver: fix broken package
Date: Mon, 06 Nov 2023 23:33:56 +0000
Message-ID: <265556.c1797032511@nixpkgs.nixlore.dev>
In-Reply-To: <265556@nixpkgs.nixlore.dev>
References: <265556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265556#issuecomment-1797032511
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jecaro I know this rolls back some of the changes on the 8.3 upgrade, but I think this puts us in a better place to support different Perl versions than upstream. We will have to use upstreams vendoring for a few packages, but for the most part slimserver runs fine in the tests using perlPackages. I'm open to your feedback, so if you have serious reservations let me know.

I've also improved the test further by wiring up squeezelite for an end to end test. 

@stigtsp I'd also appreciate your review if you have time. Thanks for your help.
