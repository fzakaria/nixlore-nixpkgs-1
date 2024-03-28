From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Avoid top-level `with ...;` in several packages in `pkgs/tools/`
Date: Thu, 28 Mar 2024 20:27:10 +0000
Message-ID: <299284.c2026056276@nixpkgs.nixlore.dev>
In-Reply-To: <299284@nixpkgs.nixlore.dev>
References: <299284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299284#issuecomment-2026056276
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you do know how to pull that off, that's the better PR.

Check how it's done here:
- [Using `callPackageWith` with on `python3.pkgs` ](https://github.com/Nix-Security-WG/nix-security-tracker/blob/5a72910c7a65a159d964c593e433ad3c10f5fa22/pkgs/python/default.nix#L4-L6)
- [Sample package recipe with Python inputs](https://github.com/Nix-Security-WG/nix-security-tracker/blob/main/pkgs/python/pyngo/default.nix)
