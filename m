From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains-jdk: 17.0.11 -> 21.0.3
Date: Fri, 07 Jun 2024 20:22:57 +0000
Message-ID: <318036.c2155495644@nixpkgs.nixlore.dev>
In-Reply-To: <318036@nixpkgs.nixlore.dev>
References: <318036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318036#issuecomment-2155495644
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I always forget just how ugly the package update process for the JetBrains stuff is. Such a pain.

I agree. IMO, this package demonstrates what bad practice of incorporating a package might look like. Copying chunks of scripts from upstream makes it hard for newcomers to know the intricate details of how to make the configure/build/install process right, which only becomes worse when upgrading to a newer version involves merging updated scripts. In this case, it takes hours to diagnose the issue caused by the additional dependency to the apache thrift module introduced in JCEF 867.

> Also, are the unsigned/unverified commits intentional?

No. I will have to check my settings some time.
