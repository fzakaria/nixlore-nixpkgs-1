From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] rocmPackages_6: init at 6.0.2(?)
Date: Tue, 19 Mar 2024 14:03:34 +0000
Message-ID: <289187.c2007269013@nixpkgs.nixlore.dev>
In-Reply-To: <289187@nixpkgs.nixlore.dev>
References: <289187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289187#issuecomment-2007269013
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I'm currently trying to use this with Ollama, rocblas seems to just get stuck forever on `4 warnings generated when compiling for gfx942`

I'm also running a `nixpkgs-review` on this PR and at least `rocmlir-rock`and `rocmlir` are broken
