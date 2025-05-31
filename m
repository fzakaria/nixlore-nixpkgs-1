From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Sat, 31 May 2025 21:03:39 +0000
Message-ID: <385143.c2925726320@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#issuecomment-2925726320
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't have the infrastructure to measure it. That would be the same if desync was hosted somewhere else really. Last month we received contributions from 872 different people. Assuming a 1/100 contributor ratio, we have 89k users? If 100 of them adopt desync next month, we will lose 1 PR? Assuming the service is one maintained by the core contributors?

What we can see is how many issues are being raised against desync and check the user footgun claim, and gain more practical experience with it. Maybe we find out that desync kinda sucks, and in the process discover a better way to do things. That's what feature flags are for.

Even as an experienced nixpkgs contributor, sometimes it's nice to be able to apply a security upgrade immediately, and handle the side-quest afterwards. Especially in institutions where they have strict rules, I can see how a feature like this could encourage adoption, and lead to more contributors in aggregate.

I think the main concern of this PR is that it puts more pressure on core contributors. But I really think the risk is inflated. There are other bigger levers to pull. Like improving the tooling, process and contributor experience, that have a bigger impact than anything this PR could do. And if you asked @Ekleog nicely, maybe he could be enclined to help out.
