From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/top-level: fail more helpfully on forbidden dependencies
Date: Sat, 28 Oct 2023 08:16:05 +0000
Message-ID: <262047.c1783744375@nixpkgs.nixlore.dev>
In-Reply-To: <262047@nixpkgs.nixlore.dev>
References: <262047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262047#issuecomment-1783744375
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated this to add helpful information for getting rid of forbidden dependencies, and added disallowedRequisites to the description for searchability (I don't think it's such a good idea to rename the option, since it's a very different mechanism).

Is there actually a good way to test build failures?
