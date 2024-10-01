From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flyctl: 0.3.6 -> 0.3.10
Date: Tue, 01 Oct 2024 04:25:48 +0000
Message-ID: <345382.c2384759360@nixpkgs.nixlore.dev>
In-Reply-To: <345382@nixpkgs.nixlore.dev>
References: <345382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345382#issuecomment-2384759360
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We halted backports with the switch from 0.2.x to 0.3.x

I vaguely feel like they should be backportable - the only change I'm a bit unsure of is a bump of the docker related dependencies in 0.3.x

I've been meaning to ask up stream if everything is backwards compatible, haven't gotten around to it yet though.
