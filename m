From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rocmPackages: extend ISA compatibility
Date: Wed, 24 Apr 2024 20:45:41 +0000
Message-ID: <298388.rc1578501731@nixpkgs.nixlore.dev>
In-Reply-To: <298388.rc1545510480@nixpkgs.nixlore.dev>
References: <298388@nixpkgs.nixlore.dev> <298388.rc1545510480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298388#discussion_r1578501731
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/rocblas/default.nix b/pkgs/development/rocm-modules/6/rocblas/default.nix

Yes, this would get us down to 2.7GB: https://github.com/NixOS/nixpkgs/commit/89ab15f76cbafe1c1166b05bf4e49298879db998
