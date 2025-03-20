From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kmscon: prevents entering the desktop environment
Date: Thu, 20 Mar 2025 14:21:32 +0000
Message-ID: <385497.c2740625166@nixpkgs.nixlore.dev>
In-Reply-To: <385497@nixpkgs.nixlore.dev>
References: <385497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385497#issuecomment-2740625166
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is solution one: https://github.com/NixOS/nixpkgs/pull/391574

Solution two would be adding in a patch then using a shell script to launch graphical sessions like this https://github.com/Aetf/kmscon/pull/101 (not a fan of this one since it's somewhat cumbersome, but who knows).

I'll close the issue once the PR is merged
