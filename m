From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 24.11 rename codeName to Vicuna
Date: Thu, 13 Jun 2024 12:21:23 +0000
Message-ID: <318511.c2165500039@nixpkgs.nixlore.dev>
In-Reply-To: <318511@nixpkgs.nixlore.dev>
References: <318511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318511#issuecomment-2165500039
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's take a look 11 years back onto LWN https://lwn.net/Articles/544794/ where Fedora tried something similar:

> But, to others, simply changing the release name amounts to "papering over" the real issue, which is ensuring that the build and QA tools can handle arbitrary UTF-8 text. Surely it is better to spend a little time now to fix the issues than to avoid them, the thinking went. Williamson, however, disagreed, [calling it](https://lwn.net/Articles/545769/) "a question of priorities" in light of Fedora's human resources and release schedule. Later, he [elaborated](https://lwn.net/Articles/545770/) that fixing UTF-8 support in the problematic tools in separate branches would be acceptable, if it did not slow down the release:

> You want to set up a side project to spin some images with crazy release names and see what breaks and fix that, then you know, go for it. But I'm trying to ship an operating system that works here, and leaving something we know is causing all kinds of problems in the problematic state just so we can keep finding exciting new problems to fix does not suffuse me with joy.
If we have to compromise on just papering it over for Alpha, I mean, _fine_. But seriously: sometimes papering it over is just the right thing to do.
