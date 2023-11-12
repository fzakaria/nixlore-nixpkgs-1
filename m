From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pterm: init at 6.0.4
Date: Sun, 12 Nov 2023 01:00:33 +0000
Message-ID: <264288.c1806963669@nixpkgs.nixlore.dev>
In-Reply-To: <264288@nixpkgs.nixlore.dev>
References: <264288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264288#issuecomment-1806963669
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems the darwin build fails. Could this be patched to work under `pkgsLLVM.pterm`? If that still fails on ofborg then just mark it broken on darwin.

@ofborg build pkgsLLVM.pterm
