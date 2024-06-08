From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.tensordict: disable flaky test
Date: Sat, 08 Jun 2024 06:39:55 +0000
Message-ID: <318111.c2155838830@nixpkgs.nixlore.dev>
In-Reply-To: <318111@nixpkgs.nixlore.dev>
References: <318111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318111#issuecomment-2155838830
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM but do we have an upstream issue for this?

It's not clear if it comes from our sandbox or not. Also, I have no idea for how long this has been present. I was able to build this version of `tensordict` on the same hardware several times in the past. I have no idea why this issue started to appear now.
