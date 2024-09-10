From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/renovate: set service type to simple
Date: Tue, 10 Sep 2024 15:21:20 +0000
Message-ID: <334557.c2341237315@nixpkgs.nixlore.dev>
In-Reply-To: <334557@nixpkgs.nixlore.dev>
References: <334557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334557#issuecomment-2341237315
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I personally have never come across a use case where I want to run a program after a previously scheduled unit finished. Does anyone have a use case for this?

yes. it's a pretty important feature of systemd to properly setup dependencies and ordering of services. it's used all the time.

> To me, it just seems like a bug if the unit is stuck in activating during its whole lifetime.

no, that's the expected behaviour.
