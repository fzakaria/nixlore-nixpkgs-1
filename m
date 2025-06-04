From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensnitch: 1.6.9 -> 1.7.0.0
Date: Wed, 04 Jun 2025 21:20:35 +0000
Message-ID: <412616.c2941520820@nixpkgs.nixlore.dev>
In-Reply-To: <412616@nixpkgs.nixlore.dev>
References: <412616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412616#issuecomment-2941520820
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No wonder this "worked" on my system!

> huh, alright, that is surprising... Upstream changed some libs, but most of those just go stuff covered by the vendor hash part. I'll have to rerun build and VM test and closely monitor what it complains about. I had it running on my own machine (outside VM test) and that seemed to work, but maybe i missed something...

While my rules apply to absolute paths, most stuff not started from a console already executes the absolute path, and for most other things i probably reflexively it "allow"...
