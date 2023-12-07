From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/hardware/ipu6: update all related packages
Date: Thu, 07 Dec 2023 08:30:12 +0000
Message-ID: <268618.c1844887659@nixpkgs.nixlore.dev>
In-Reply-To: <268618@nixpkgs.nixlore.dev>
References: <268618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268618#issuecomment-1844887659
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> All of these libraries should come from `ipu6-camera-bins` and for some reason they're not being found while building icamerasrc (likely related with them being in a folder for the ipu target now).

Does it work if you patchelf them to these paths in the fixup phase, rather than trying to patch all consumers?
