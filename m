From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/invidious: cleanup, allow for easy scaling and load balancing, add http3-ytproxy
Date: Fri, 24 Nov 2023 23:46:30 +0000
Message-ID: <265857.c1826142589@nixpkgs.nixlore.dev>
In-Reply-To: <265857@nixpkgs.nixlore.dev>
References: <265857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265857#issuecomment-1826142589
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Updated so the database changes now only apply by default for `system.stateVersion >= 24.05`.

What if a user is following `nixos-unstable` ?
He might still have `stateVersion = 23.11` in his config but at the same time he would be running a recent version of invidious.
Wouldn't it complain about not finding the database ?
