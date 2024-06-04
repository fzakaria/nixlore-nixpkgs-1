From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: declare darwin as badPlatform
Date: Tue, 04 Jun 2024 20:23:27 +0000
Message-ID: <268572.c2148355903@nixpkgs.nixlore.dev>
In-Reply-To: <268572@nixpkgs.nixlore.dev>
References: <268572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268572#issuecomment-2148355903
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's been a while and I'm vaguely sorry to necromance this PR, but I am just doing some digging into what it would take to get microdnf to compile again on darwin and this is probably one of the best places for people to find this information :)

Upstream RPM can be built on darwin again starting with 4.19.1.1:
https://github.com/rpm-software-management/rpm/issues/2807

So if this gets upgraded, this might be build-able again. Maybe I can convince some of my colleagues to take a look.
