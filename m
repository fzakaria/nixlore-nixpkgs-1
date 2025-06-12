From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] z3: build with cmake, 4.15.0 -> 4.15.1
Date: Thu, 12 Jun 2025 20:52:32 +0000
Message-ID: <415966.c2968124368@nixpkgs.nixlore.dev>
In-Reply-To: <415966@nixpkgs.nixlore.dev>
References: <415966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415966#issuecomment-2968124368
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, while i was here i cleaned up the java outputs not actually being in the java output, which obviously needed changes on the ghidra plugin (the only user of the java output)
