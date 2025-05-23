From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "SSL certificate problem: unable to get local issuer certificate" on several packages
Date: Fri, 23 May 2025 17:57:29 +0000
Message-ID: <409848.c2905363683@nixpkgs.nixlore.dev>
In-Reply-To: <409848@nixpkgs.nixlore.dev>
References: <409848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409848#issuecomment-2905363683
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `staging` process takes a while, the change will not reach `unstable` immediately.

Until then, you can either try to unset `NIX_SSL_CERT_FILE`, remove `NIX_SSL_CERT_FILE` from `lib/fetchers.nix` or disable the sandbox temporarily.

Is your nix installation user-only or system-wide?
