From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Crash when a program uses openCL with AMD
Date: Sat, 11 Apr 2026 19:47:56 +0000
Message-ID: <305108.c4230072130@nixpkgs.nixlore.dev>
In-Reply-To: <305108@nixpkgs.nixlore.dev>
References: <305108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305108#issuecomment-4230072130
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think there's anything we can do here on the ROCm packaging side as AMD aren't supporting anything older than GCN 5.1 in modern ROCm. Using Rusticl is the best move.
