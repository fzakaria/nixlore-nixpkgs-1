From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 24.11 rename codeName to Vicuna
Date: Thu, 13 Jun 2024 14:33:16 +0000
Message-ID: <318511.c2165855196@nixpkgs.nixlore.dev>
In-Reply-To: <318511@nixpkgs.nixlore.dev>
References: <318511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318511#issuecomment-2165855196
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 11 years later, we still do not have the backbone to unite against this sort of issues. A real loss for the celebration of diversity and upholding our values of welcoming everyone.
> 
> This is disappointing to say the least.

As one of the many people who spent a very non-negligible time trying to figure out why on earth I couldn't use the dotnet cli at all(days before the issue was posted iirc), and then spent more time trying to come up with somewhat decent solutions to this, and given how much stuff this breaks, it is probably better to not make every single dotnet contributor manually change their OS name(which they might not even have the correct permissions to do in their environment) until there is some way to work around it. 

This is a temporary one character change that lets people actually use the dotnet cli, and to use the nix tooling to update and modify the entire dotnet ecosystem in nixpkgs. I don't find it super reasonable to force so many people to have a nonfunctional development environment if there hasn't been a fix in over 2 weeks.
