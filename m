From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mono: fix build on gcc 14
Date: Mon, 06 Jan 2025 13:45:59 +0000
Message-ID: <370711.c2573144599@nixpkgs.nixlore.dev>
In-Reply-To: <370711@nixpkgs.nixlore.dev>
References: <370711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370711#issuecomment-2573144599
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We’re still shipping complex JIT runtimes and application frameworks that were already EOL five to seven years ago? We should probably remove the old Mono versions, not fix them…
