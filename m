From: "1blckhrt" <1blckhrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "SSL certificate problem: unable to get local issuer certificate" on several packages
Date: Fri, 22 May 2026 12:04:24 +0000
Message-ID: <409848.c4518482780@nixpkgs.nixlore.dev>
In-Reply-To: <409848@nixpkgs.nixlore.dev>
References: <409848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409848#issuecomment-4518482780
X-GitHub-Login: 1blckhrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting this same issue in a corporate environment with Zscaler, but the sandbox option workaround did fix it. Not sure of the status of any proper fixes/patches though.

I'm using Ubuntu 26.04 in WSL with Determinate Nix installed with the SSL cert option, and Home Manager 25.11. Happy to test any fixes if needed.
