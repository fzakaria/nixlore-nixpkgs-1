From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking issue] `buildFHSEnv`-based derivations in nixpkgs often omit `version`
Date: Tue, 26 Nov 2024 20:29:12 +0000
Message-ID: <336576.c2501855681@nixpkgs.nixlore.dev>
In-Reply-To: <336576@nixpkgs.nixlore.dev>
References: <336576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336576#issuecomment-2501855681
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with `./pkgs/tools/package-management/appimage-run/default.nix` we will run into trouble, because passing the `version` parameter is not enforced, but just optional.
