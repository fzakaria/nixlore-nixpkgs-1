From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangohud: fix cross build
Date: Sat, 26 Apr 2025 17:07:40 +0000
Message-ID: <401554.c2832442652@nixpkgs.nixlore.dev>
In-Reply-To: <401554@nixpkgs.nixlore.dev>
References: <401554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401554#issuecomment-2832442652
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, that did the trick! I still got one crash in ~50 attempts, but now the cross build doesn't crash 100% and the njative build is MUCH more stable. Seems there were two issues, one of which just more likely (and fixed now)
