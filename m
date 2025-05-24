From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libapparmor: avoid generating __pycache__ in tests
Date: Sat, 24 May 2025 10:14:23 +0000
Message-ID: <409081.c2906740707@nixpkgs.nixlore.dev>
In-Reply-To: <409081@nixpkgs.nixlore.dev>
References: <409081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409081#issuecomment-2906740707
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg will time out, because staging - if not on a dependency, then on `apparmor-parser` as part of the VM test closure. That build takes roughly an hour on my laptop and will take longer on ofborg under load.
