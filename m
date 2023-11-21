From: "frogamic" <frogamic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaylock-fancy: unstable-2021-10-11 -> unstable-2023-11-21
Date: Tue, 21 Nov 2023 03:26:58 +0000
Message-ID: <268845.c1820155025@nixpkgs.nixlore.dev>
In-Reply-To: <268845@nixpkgs.nixlore.dev>
References: <268845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268845#issuecomment-1820155025
X-GitHub-Login: frogamic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Works for me. Also, why did you add then remove meta.mainProgram?

I removed it because it matches `pname` which is the default if mainProgram is not supplied
