From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] valhalla: 3.4.0 -> 3.5.1
Date: Thu, 06 Feb 2025 07:50:20 +0000
Message-ID: <375449.c2639076654@nixpkgs.nixlore.dev>
In-Reply-To: <375449@nixpkgs.nixlore.dev>
References: <375449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375449#issuecomment-2639076654
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just checked on Hydra, 

[otb](https://hydra.nixos.org/job/nixpkgs/trunk/otb.x86_64-linux)  was already broken before this PR, but [spatialite_tools](https://hydra.nixos.org/job/nixpkgs/trunk/spatialite_tools.x86_64-linux) was broken by THIS PR.
