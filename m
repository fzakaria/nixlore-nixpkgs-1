From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 24.11 rename codeName to Vicuna
Date: Thu, 13 Jun 2024 18:24:49 +0000
Message-ID: <318511.c2166505685@nixpkgs.nixlore.dev>
In-Reply-To: <318511@nixpkgs.nixlore.dev>
References: <318511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318511#issuecomment-2166505685
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What makes it hard is when everyone has already concluded there's nothing left to do

Nobody has said that there's nothing left to do. This is a simple solution that we can use to make dotnet work, while we wait for a fix upstream or for someone to submit a patch to nixpkgs. 

That being said, in the small chance than neither of those 2 things happen when it gets closer to the 24.11 release, perhaps it would be a good idea to make the original issue a blocker for release until upstream is fixed, or a patch is submitted. In the unlikely case that it's a lot closer to release without a solution, then maybe the discussion should happen again about the name. Given that the goal is to have the nix constitutional assembly together by September, there's at least some chance there will be more community structure to discuss problems like this before the next release.
