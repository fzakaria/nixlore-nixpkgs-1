From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.triton*: 2.1.0 -> 3.0.0
Date: Wed, 02 Oct 2024 17:13:11 +0000
Message-ID: <328247.c2389193057@nixpkgs.nixlore.dev>
In-Reply-To: <328247@nixpkgs.nixlore.dev>
References: <328247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328247#issuecomment-2389193057
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi! I noticed that I was running into issues with `torch.compile` due to an outdated Triton API. I was wondering what the status of this PR was?

I kinda gave up on finishing it. But it "kinda" works. I would love to have a working torch.compile tho. Maybe you guys want to finish it @C4theBomb @Jonas-Finkler . I'm able to provide a build server if you need one for llvm and triton.
