From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winePackages.{stable,unstable,staging}: cleanups
Date: Mon, 29 Apr 2024 02:52:08 +0000
Message-ID: <307450.c2081805596@nixpkgs.nixlore.dev>
In-Reply-To: <307450@nixpkgs.nixlore.dev>
References: <307450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307450#issuecomment-2081805596
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just in case, if the patches are being cleaned up: is the certificate patch applied to stable but not unstable?

I only dropped the Darwin-specific patches. The certificate patch is still applied (to stable, unstable, and staging). I’ll clarify the commit message to make that clear.
