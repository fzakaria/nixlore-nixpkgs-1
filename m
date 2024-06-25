From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse-unwrapped: 1.108.0 -> 1.109.0
Date: Tue, 25 Jun 2024 15:59:04 +0000
Message-ID: <320824.c2189342471@nixpkgs.nixlore.dev>
In-Reply-To: <320824@nixpkgs.nixlore.dev>
References: <320824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320824#issuecomment-2189342471
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adding a data point: not seeing issue with my monolith deployment, could be a worker only thing (which is not covered by nixos tests?)

I'm pretty sure that this is the case, I wouldn't expect a bump to be merged if the default way of deploying it is also busted.
That said, the nixos tests are just smoke tests (including the worker tests). I have this on my todo list, but time :shrug: 

> A test is missing then.

While I agree that the testing situation is sparse here I must ask, what do you expect? Synapse is a big piece of software and testing for all possible features? There's a reason why it makes sense to give maintainers and/or power-users the opportunity to run updates for a few days to see if they catch something.

I surely hope you don't merge any random package just because the button went green though.
