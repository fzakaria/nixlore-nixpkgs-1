From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_12: remove
Date: Sat, 02 Nov 2024 16:13:47 +0000
Message-ID: <353158.c2453035056@nixpkgs.nixlore.dev>
In-Reply-To: <353158@nixpkgs.nixlore.dev>
References: <353158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353158#issuecomment-2453035056
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Our stability promise also has exceptions for security issues in general.

What difference does it make if we already mark it broken on stable? We are not going to do any big updates that would break it anyway and we can remove it on unstable immediately after the branch off.

If we remove it, people that missed it before, need to upgrade their postgres on the old stable but at least they notice it before starting the upgrade.
