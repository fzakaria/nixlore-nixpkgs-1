From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] cuda-modules: fixed output derivations and new modules
Date: Tue, 28 May 2024 20:37:27 +0000
Message-ID: <306172.rc1617864805@nixpkgs.nixlore.dev>
In-Reply-To: <306172.patch.edbab0a02531@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev> <306172.patch.edbab0a02531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172#discussion_r1617864805
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/TODO-PR-306172.md b/TODO-PR-306172.md

> But in doing that, I saw and caught a number of different bugs/breakages. That made me think -- maybe we should have recurseIntoAttrs on all of them?

This would also expose all the variants on search.nixos.org
