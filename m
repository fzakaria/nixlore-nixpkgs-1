From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flake: allow specifying the lib argument to nixosSystem
Date: Fri, 29 Dec 2023 00:15:12 +0000
Message-ID: <273942.c1871638923@nixpkgs.nixlore.dev>
In-Reply-To: <273942@nixpkgs.nixlore.dev>
References: <273942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273942#issuecomment-1871638923
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fair enough. It's a regression. Could you add a test case somewhere?

@roberth I wasn't exactly sure where to add the test, since the `nixosSystem` function is only defined in the flake's lib output.
I added it to the flake checks, you can run it with `nix build -vL '.#checks.x86_64-linux.nixosSystemAcceptsLib'`.

Let me know if there's a better place to define this test.
