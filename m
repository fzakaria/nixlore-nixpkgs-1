From: "timon-schelling" <timon-schelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tere: 1.5.0 -> 1.5.1-unstable-2024-04-01
Date: Mon, 29 Apr 2024 10:30:14 +0000
Message-ID: <298527.c2082378407@nixpkgs.nixlore.dev>
In-Reply-To: <298527@nixpkgs.nixlore.dev>
References: <298527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298527#issuecomment-2082378407
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ProducerMatt I think u need to use `stdenv.targetPlatform.system` instead of system and accept stdenv as a parameter of the pkg function.
