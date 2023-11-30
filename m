From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia Driver fails to build
Date: Thu, 30 Nov 2023 12:07:19 +0000
Message-ID: <271035.c1833643202@nixpkgs.nixlore.dev>
In-Reply-To: <271035@nixpkgs.nixlore.dev>
References: <271035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271035#issuecomment-1833643202
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok that appears to be a dead end, besides changes in (drv) hashes the derivations are identical.

Could you verify that `nix build nixpkgs#pkgsi686Linux.nvidia-vaapi-driver --print-build-logs` fails or succeeds?
