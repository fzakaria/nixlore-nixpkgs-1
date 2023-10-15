From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys-synlig: init at 2023.10.12
Date: Sun, 15 Oct 2023 21:28:25 +0000
Message-ID: <261237.c1763508591@nixpkgs.nixlore.dev>
In-Reply-To: <261237@nixpkgs.nixlore.dev>
References: <261237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261237#issuecomment-1763508591
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added a simple litmus test to verify that the plugin loads successfully (essentially the manual test I showed in the PR description).

It looks like on Darwin things don't link quite right yet, so for now I limited the platforms to Linux ( https://logs.ofborg.org/?key=nixos/nixpkgs.261237&attempt_id=f03e6e1e-f919-40d0-95d9-3452a10866f3 )
