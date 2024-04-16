From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: document upkeep process
Date: Tue, 16 Apr 2024 09:07:18 +0000
Message-ID: <298479.c2058606309@nixpkgs.nixlore.dev>
In-Reply-To: <298479@nixpkgs.nixlore.dev>
References: <298479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298479#issuecomment-2058606309
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree reducing maintainership load for k3s is important, and minimizing the number of k3s versions we support is good!

I also think what you've proposed means there's always a supported k3s upgrade path, though it does force people on unstable to upgrade more aggressively.

I think the main reason we ended up where we are in terms of versions was based on discussion in this issue: https://github.com/NixOS/nixpkgs/pull/224483

@yajo, since you had some thoughts then, just to double check, the above proposal works for you right?

I'm okay with the proposal personally, I just use unstable (and can pluck versions off release branches if I need to).
It doesn't feel ideal if we had unlimited manpower, but we don't, so it does seem like it might be a good compromise.

Thanks for writing it up @superherointj, happy to review a docs PR and help push towards that setup if @yajo's also onboard!
