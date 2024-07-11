From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libfprint-2-tod1-broadcom: init at 5.12.018
Date: Thu, 11 Jul 2024 10:24:27 +0000
Message-ID: <326272.c2222571220@nixpkgs.nixlore.dev>
In-Reply-To: <326272@nixpkgs.nixlore.dev>
References: <326272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326272#issuecomment-2222571220
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As indicated by the `nixpkgs-check-by-name` check that was/is failing, I moved the driver to `pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix`. However, the check is still failing, now stating that `This attribute defined by […]/libfprint-2-tod1-broadcom/pacakge.nix is not a derivation`. However, I think it is? Any hints on what I'm doing wrong?
