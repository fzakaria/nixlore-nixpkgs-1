From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linger-users: Fix strict shell checks, fix for mutable users
Date: Sat, 08 Nov 2025 18:17:58 +0000
Message-ID: <363209.c3506772883@nixpkgs.nixlore.dev>
In-Reply-To: <363209@nixpkgs.nixlore.dev>
References: <363209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363209#issuecomment-3506772883
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the nixpkgs used here is from 2024, testing against _that_ is less than ideal.

I've just rebased.  I'm not convinced it was necessary -- everything still merges cleanly and I _think_ all the PR tests check the result of the merge not the tip of the PR branch -- but it doesn't do any harm either :)
