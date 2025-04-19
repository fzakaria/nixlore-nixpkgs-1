From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/siyuan: init module
Date: Sat, 19 Apr 2025 07:32:22 +0000
Message-ID: <323617.c2816589940@nixpkgs.nixlore.dev>
In-Reply-To: <323617@nixpkgs.nixlore.dev>
References: <323617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323617#issuecomment-2816589940
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada thanks for reaching out on this.

> How are you feeling about the PR, let me know if you have moved on to other things, no problem at all, I understand that working on something without feedback is frustrating. If not, I would love to help you get this merged.

I used this module for a couple of months, but eventually stopped using `siyuan` for another alternative.\
However, I would be happy to not let it all go to waste, especially if other folks are interested in this tool.

How would you like to proceed? Would you prefer to open another PR in a branch on which you have control over?

> is there a reason you didn't use dynamicuser ? If we can skip creating a user, I think this makes people's machine state simpler.

I was afraid that it wouldn't play nice with the `authCodeFile` option...
I don't know much about `DynamicUser`: how would one be able to provide at least read access to the secret file to a "dynamic user"?

> I don't see any of the hardening options. I don't think it's needed to merge, but it would be a nice to have ?

Fair point. I don't have deep knowledge about these options, and didn't have time or resources to learn more about them.
