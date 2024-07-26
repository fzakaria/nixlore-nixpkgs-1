From: "agj" <agj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodejs: use ninja for build
Date: Fri, 26 Jul 2024 13:42:33 +0000
Message-ID: <327653.c2252794401@nixpkgs.nixlore.dev>
In-Reply-To: <327653@nixpkgs.nixlore.dev>
References: <327653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327653#issuecomment-2252794401
X-GitHub-Login: agj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @agj, thanks! Do you have `sandbox = true` in you `nix.conf`? Just asking so that I can reproduce the failure.

Ah, no, it's set to `false`. I guess it's better the other way around for these purposes? I'm still a Nix novice.
