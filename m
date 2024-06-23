From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sysdig: 0.37.1 -> 0.38.0
Date: Sun, 23 Jun 2024 16:43:07 +0000
Message-ID: <321770.c2185148596@nixpkgs.nixlore.dev>
In-Reply-To: <321770@nixpkgs.nixlore.dev>
References: <321770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321770#issuecomment-2185148596
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, if it complains about clang, does it mean it wants to compile something with clang (to BPF?)

Does passing it clang in buildInputs and/of nativeBuildInputs change anything?
