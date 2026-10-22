From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "SSL certificate problem: unable to get local issuer certificate" on several packages
Date: Thu, 22 Oct 2026 08:55:47 +0000
Message-ID: <409848.c6336817258@nixpkgs.nixlore.dev>
In-Reply-To: <409848@nixpkgs.nixlore.dev>
References: <409848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409848#issuecomment-6336817258
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 33\. I'm getting this same issue in a corporate environment with Zscaler, but the sandbox option workaround did fix it. Not sure of the status of any proper fixes/patches though.
>      I'm using Ubuntu 26.04 in WSL with Determinate Nix installed with the SSL cert option, and Home Manager 25.11. Happy to test any fixes if needed.

I'm not sure there is going to be a "proper fix" beyond the one documented at https://nixos.org/manual/nixpkgs/stable/#sec-pkgs-fetchers-proxy, although given this seems to be biting multiple people, it looks like we could at least improve the documentation somewhat.

Information I'd be interested in to debug this further:

* Whether the problem recurs when using https://github.com/nixos/nix rather than Determinate Nix
* The results from @TomaSajt's requested test at https://github.com/NixOS/nixpkgs/issues/409848#issuecomment-3049260459
