From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: bambu-studio, orca-sclicer: update
Date: Thu, 04 Jul 2024 06:04:09 +0000
Message-ID: <321685.c2208180007@nixpkgs.nixlore.dev>
In-Reply-To: <321685@nixpkgs.nixlore.dev>
References: <321685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321685#issuecomment-2208180007
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just saw that the bambu studio package already has a workaround for this, but the patches get overwritten in the orca slicer package. So you probably just want to remove the whole patches = [...] from orca slicer to inherit them from bambu studio.

These packages are slightly out of phase. Inheriting patches caused issues in the past https://github.com/NixOS/nixpkgs/pull/296839.
