From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-manager: 4.1.0 -> 5.0.0
Date: Sun, 01 Dec 2024 20:30:42 +0000
Message-ID: <359479.c2510239303@nixpkgs.nixlore.dev>
In-Reply-To: <359479@nixpkgs.nixlore.dev>
References: <359479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359479#issuecomment-2510239303
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure how the build systems is involved in the backporting decision other than if it builds or not?

It not only has to build but we also need to check if it actually runs. Since this is an application with a GUI this needs to be done on a running 24.05 system, i.e. in a VM. I don't see a benefit in backporting since we only support 24.05 for one month and the other changes do not warrant a backport. I've seen so much weird stuff failing unpredictably doing backporting work over the years.

I'm gonna remove the 24.05 backport label. Feel free to add it again if you want to test it.
