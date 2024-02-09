From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/github-runners: remove single runner module, rework default name, add `noDefaultLabels`
Date: Fri, 09 Feb 2024 17:06:09 +0000
Message-ID: <284814.c1936283490@nixpkgs.nixlore.dev>
In-Reply-To: <284814@nixpkgs.nixlore.dev>
References: <284814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284814#issuecomment-1936283490
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `serviceOverrides` should do the job.

with `serviceOverrides` i need to figure out what all the default values are as well as keep a close eye on every PR to this module so i can defensively block new options as they are added

but i guess that is what i will need to do - ok, thanks
