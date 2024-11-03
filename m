From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking issue] `buildFHSEnv`-based derivations in nixpkgs often omit `version`
Date: Sun, 03 Nov 2024 22:59:51 +0000
Message-ID: <336576.c2453609304@nixpkgs.nixlore.dev>
In-Reply-To: <336576@nixpkgs.nixlore.dev>
References: <336576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336576#issuecomment-2453609304
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is it all `1.0.0` (seems odd for me)? Or the same version as the package (then how would you deal with multiple packages being combined in a single one)?

The same version as the package corresponding to `meta.mainProgram` or `runScript`, if it exists (e.g. heroic's FHSEnv should obviously share a version with the heroic package).

Side note: `./pkgs/tools/package-management/appimage-run/default.nix` seems like a false positive.
