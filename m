From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.netbox-bgp: 0.14.0 -> 0.15.0
Date: Thu, 16 Jan 2025 17:43:18 +0000
Message-ID: <374081.c2596339523@nixpkgs.nixlore.dev>
In-Reply-To: <374081@nixpkgs.nixlore.dev>
References: <374081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374081#issuecomment-2596339523
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This version seems to require netbox 4.2?

Oh, you are right. I assumed that nixpkgs-unstable would already be on netbox 4.2, which is not the case. We should wait with merging this.

This package should definitely not be backported to 24.11 until netbox 4.2 is also backported.
