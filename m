From: "jrick" <jrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_22: 1.22.1 -> 1.22.2
Date: Thu, 11 Apr 2024 20:52:19 +0000
Message-ID: <301373.c2050519727@nixpkgs.nixlore.dev>
In-Reply-To: <301373@nixpkgs.nixlore.dev>
References: <301373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301373#issuecomment-2050519727
X-GitHub-Login: jrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm a nix newbie and wondering about the process this goes through until it reaches `nixpkgs-unstable`? Is that documented somewhere?
> 
> When can I expect to be able to use this version?

This confused me for a while searching online to figure out how the branching worked, but I think this is the best explanation: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#staging.  I saw merges from master -> staging and figured everything is meant to hit master first.  I didn't realize staging also would be eventually merged back into master.
