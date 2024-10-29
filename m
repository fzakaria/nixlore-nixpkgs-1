From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/version: allow overriding, use 24-bit colour code
Date: Tue, 29 Oct 2024 18:25:56 +0000
Message-ID: <351736.c2445035421@nixpkgs.nixlore.dev>
In-Reply-To: <351736@nixpkgs.nixlore.dev>
References: <351736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351736#issuecomment-2445035421
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't believe we can. That said, backwards compatibility probably doesn't matter much here, as other equally up-to-date distros, like Fedora or Arch, have used a 24-bit ANSI_COLOR for years with no reported issues, and they're probably running on a lot more non-sRGB screens than NixOS is.
