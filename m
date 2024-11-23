From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMavenPackage: Add `overrideMavenAttrs` function and `buildOffline` documentation
Date: Sat, 23 Nov 2024 19:09:06 +0000
Message-ID: <313152.c2495624425@nixpkgs.nixlore.dev>
In-Reply-To: <313152@nixpkgs.nixlore.dev>
References: <313152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313152#issuecomment-2495624425
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is interesting. I'm generally not opposed to this, but I think the plan should be to eventually remove `buildMavenPackage` in favor of setup hooks. @NixOS/java: thoughts?

I have discussed the same thing with @wegank today and I agree that setup hooks might be an even better improvement.

So we could first merge that in and setup the switch to setup hooks in a future pr. I am fine with contributing to that too.

What do you think?
