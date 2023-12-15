From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Initrd verify stage 2
Date: Fri, 15 Dec 2023 07:48:48 +0000
Message-ID: <273593.rc1427655745@nixpkgs.nixlore.dev>
In-Reply-To: <273593.patch.65045b1dbce7@nixpkgs.nixlore.dev>
References: <273593@nixpkgs.nixlore.dev> <273593.patch.65045b1dbce7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273593#discussion_r1427655745
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/initrd-verify.secret b/nixos/tests/initrd-verify.secret
> @@ -0,0 +1 @@
> +not-secret:0f9ZmCOeRdEa5HitWkOOfQDJQcrif06V+apZpSSHJ/WZL9ZDI2Guw7qEw3/cjBtKgh1r8MJoqQPWUmkL4gjZ5g==

To fix the editorconfig check we probably need to add a line sort of like https://github.com/NixOS/nixpkgs/blob/28089f8874ffdd06c52dc3b8e94dccf6ac8fffa8/.editorconfig#L82
