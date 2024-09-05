From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/endlessh-go: fix firewall bugs
Date: Thu, 05 Sep 2024 16:16:53 +0000
Message-ID: <339701.c2332145694@nixpkgs.nixlore.dev>
In-Reply-To: <339701@nixpkgs.nixlore.dev>
References: <339701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339701#issuecomment-2332145694
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can you explain why you think this potential security bugfix shouldn't be backported? isn't it as simple as adding a label to the PR?

I don't see it being that significant of a bug, you can easily recreate the fix. If it had a CVE, of course it would be backported. But something this simple, I don't see it being entirely necessary to backport. Especially since we're two months out to 24.11.
