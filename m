From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-component-tests: Remove top level attribute
Date: Thu, 09 Jan 2025 04:16:59 +0000
Message-ID: <364068.c2579149566@nixpkgs.nixlore.dev>
In-Reply-To: <364068@nixpkgs.nixlore.dev>
References: <364068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364068#issuecomment-2579149566
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That way they aren't run by nixpkgs-review, the de facto standard review tool right now. A proposal to run passthru tests is stuck: https://github.com/Mic92/nixpkgs-review/pull/397.

There are other mechanisms than passthru tests. You could create a meta derivation that depends on all of the components.
There are possibly other ways to deal with it, I'm leaving that up to someone who is invested in the HA ecosystem.

> I agree what we have right now is a hack, but the status quo really has the smallest impact on everyone involved

That's easy to say, but I don't think it's true. Having anything go through the staging workflow sucks big time, and this is nudging more packages to take that path.
