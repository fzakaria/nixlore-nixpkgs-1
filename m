From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] {folly,fizz,mvfst,wangle,fbthrift,fb303,edencommon,watchman}: 2024.11.18.00 -> 2024.12.09.00
Date: Fri, 20 Dec 2024 01:11:26 +0000
Message-ID: <362234.c2556054921@nixpkgs.nixlore.dev>
In-Reply-To: <362234@nixpkgs.nixlore.dev>
References: <362234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362234#issuecomment-2556054921
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> updating the other libraries would really cause more then 1000 rebuilds (and not less then that)

The thermostat in my place would agree with that 😆 

> I'm too not sure what to do here, hence I ask for @vcunat's advice on the idea of merging all of the updates to `staging-next`

Fair enough, I'll await their advice too.

In either case, I've just rebased this on recent commits to staging, including the commits for skipping the timing tests that fail under load, so at least there is one less reason for folly to fail in hydra.
