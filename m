From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsStatic.dnsperf`
Date: Fri, 03 Jan 2025 06:30:47 +0000
Message-ID: <370498.c2568749732@nixpkgs.nixlore.dev>
In-Reply-To: <370498@nixpkgs.nixlore.dev>
References: <370498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370498#issuecomment-2568749732
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a warning turned error upon gcc bump. See https://discourse.nixos.org/t/error-builder-for-jack1-0-125-0-drv-failed-with-exit-code-2/58186
