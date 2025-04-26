From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.scx: init
Date: Sat, 26 Apr 2025 13:54:36 +0000
Message-ID: <401972.c2832221397@nixpkgs.nixlore.dev>
In-Reply-To: <401972@nixpkgs.nixlore.dev>
References: <401972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401972#issuecomment-2832221397
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Just that scx.service starts up?

Exactly. Usually if we have a bug/packaging issue, some schedulers will fail to start. 

> Would it be better to do a single test with specialisations, so switching scheduler is also tested, and so that we don't need to run 6 different VMs?

I like the idea. An example of a test using specialisation and restarting the machine to switch to a different specialisation would be nice.
