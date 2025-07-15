From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.kasts: fails to launch on x86_64-linux
Date: Tue, 15 Jul 2025 08:56:52 +0000
Message-ID: <418253.c3072773069@nixpkgs.nixlore.dev>
In-Reply-To: <418253@nixpkgs.nixlore.dev>
References: <418253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418253#issuecomment-3072773069
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I thought 25.05 wouldn't be affected because the default taglib version was only bumped on 25.11, but looking at it now, it made it into 25.05. I'll backport the fix in a second.
