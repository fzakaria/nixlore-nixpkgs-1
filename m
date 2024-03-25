From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: improvements and overrideSDK rewrite
Date: Mon, 25 Mar 2024 20:59:26 +0000
Message-ID: <287609.c2018904821@nixpkgs.nixlore.dev>
In-Reply-To: <287609@nixpkgs.nixlore.dev>
References: <287609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287609#issuecomment-2018904821
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@toonn I think I addressed most of the feedback in the latest commit. I’m refraining from squashing due to the complexity of the changes. Once everything is approved, I can squash the optimization commit down.

The only thing I haven’t addressed is the remapping logic. I need to recursively walk `nix-support` and figure out a solution to the replacement issue.
