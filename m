From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: add new implementation
Date: Sat, 30 May 2026 02:15:25 +0000
Message-ID: <308801.c4581319179@nixpkgs.nixlore.dev>
In-Reply-To: <308801@nixpkgs.nixlore.dev>
References: <308801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308801#issuecomment-4581319179
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > One thing to keep in mind is the existence of #307562.
> 
> I did see that issue. I haven't tested against [#307562 (comment)](https://github.com/NixOS/nixpkgs/pull/307562#issuecomment-2087015893) yet, but I'll do so shortly and paste the results. I started this PR as a 1-to-1 port of the perl code, so I'm "hoping" that this issue is also present in this PR, then they can be addressed together.

@jmbaur Did you ever get around to this?

I am quite certain this issue is still present in `switch-to-configuration-ng`.

I filed a draft PR:

* https://github.com/NixOS/nixpkgs/pull/525813

CC @dasJ
