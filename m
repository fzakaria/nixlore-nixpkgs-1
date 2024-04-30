From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby_3_2: 3.2.3 -> 3.2.4
Date: Tue, 30 Apr 2024 22:16:47 +0000
Message-ID: <306826.c2087559958@nixpkgs.nixlore.dev>
In-Reply-To: <306826@nixpkgs.nixlore.dev>
References: <306826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306826#issuecomment-2087559958
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note this was handled on staging by #306286

Thanks for pointing out.
I think this should have gone to master still. Because it's a small build (I had it built quickly in a small machine) and it's a security issue.
It did not cross my mind to look up at staging for this.
I know the trouble rework generates, so it's unfortunate.
Thanks for following up with corrections for the problems I caused.
Root issue, I still think, is to push for staging what can/should be handled on master. On the other hand, I should have noticed, somehow.
