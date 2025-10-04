From: "Kamillaova" <Kamillaova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vpp: init module
Date: Sat, 04 Oct 2025 22:52:10 +0000
Message-ID: <347797.r3302102919@nixpkgs.nixlore.dev>
In-Reply-To: <347797@nixpkgs.nixlore.dev>
References: <347797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347797#pullrequestreview-3302102919
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM!

As before, the only problems I see are related to the  `kernelModule` option (esp it's strange default value) and hugepages autoSetup, which can be dangerous. But if these are upstream recommendations, then, well, okay.

~~Let's merge it on 10 oct :3~~

Reviewed-by: Kamillaova <Kamillaova@users.noreply.github.com>
