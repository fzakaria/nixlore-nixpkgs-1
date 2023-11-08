From: "evanrichter" <evanrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneVPL for intel gpus
Date: Wed, 08 Nov 2023 19:32:32 +0000
Message-ID: <264621.c1802525559@nixpkgs.nixlore.dev>
In-Reply-To: <264621@nixpkgs.nixlore.dev>
References: <264621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264621#issuecomment-1802525559
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu From your message on the last PR which I messed up by pinging everyone:

> I'd rather just target staging here

That's why I rebased to staging and changed the PR to target staging. So I should rebase my commits (back) onto master but still target staging branch? I'll read the contributing guide again with a closer eye so I don't screw up this PR also ;)

> If you're using rev mode, you need to compare your branch's head to its merge base with master

I'm struggling with nixpkgs-review. If I rebase to master then force push, I can use the `pr` mode, but then I risk blowing up the thread, so I think I want to stay with `rev` mode to test locally? But it's not clear how to do what you are saying. Am I trying to do a 3-way compare of HEAD, HEAD~3 (because I have 4 commits), and master?
