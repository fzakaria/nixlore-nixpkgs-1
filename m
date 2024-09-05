From: "master-hax" <master-hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/endlessh-go: fix firewall bugs
Date: Thu, 05 Sep 2024 05:19:19 +0000
Message-ID: <339701.c2330619124@nixpkgs.nixlore.dev>
In-Reply-To: <339701@nixpkgs.nixlore.dev>
References: <339701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339701#issuecomment-2330619124
X-GitHub-Login: master-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks @RossComputerGuy 

>This PR might not be backported to 24.05 with 24.11 being worked on and this doesn't fix any failures.

i see in the [backport criteria](https://github.com/NixOS/nixpkgs/blob/d88425e91ca77d6041fd0c1801012bcbe0fae56b/CONTRIBUTING.md#criteria-for-backporting-changes)

>Anything that does not cause user or downstream dependency regressions can be backported

can you explain why you think this potential security bugfix shouldn't be backported? isn't it as simple as adding a label to the PR?
