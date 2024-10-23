From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] legcord: 1.0.1 -> 1.0.2
Date: Wed, 23 Oct 2024 13:57:36 +0000
Message-ID: <350123.c2432298198@nixpkgs.nixlore.dev>
In-Reply-To: <350123@nixpkgs.nixlore.dev>
References: <350123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350123#issuecomment-2432298198
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you didn't actually use cherry-pick here, right? Would you mind cherry-picking the commits that you want to backport from the master branch, so that we have git include the cherry-pick information automatically?

Correct, the source build from master [has issues with electron](https://github.com/NixOS/nixpkgs/pull/347988#issuecomment-2408205833) on the release branch and armcord/legcord was always a binary build on 24.05. Given we are a month away from 24.11 release, my current thought is to leave it working as is and let the binary build be retired with 24.05. I am backporting the intent (legcord -> 1.0.2) rather than the actual source build in this case.
