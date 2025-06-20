From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sonar-scanner-cli-minimal: init at 7.1.0.4889
Date: Fri, 20 Jun 2025 05:31:57 +0000
Message-ID: <409394.rc2158084269@nixpkgs.nixlore.dev>
In-Reply-To: <409394.rc2157494411@nixpkgs.nixlore.dev>
References: <409394@nixpkgs.nixlore.dev> <409394.rc2157494411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409394#discussion_r2158084269
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sonar-scanner-cli/minimal.nix b/pkgs/by-name/so/sonar-scanner-cli/minimal.nix

I'm not too sure how the _Source_ links on the nixpkgs@nixos-unstable package browser are generated, but it looks like it doesn't really play well with aliases in `pkgs/top-level/all-packages.nix` (e.g. `curl`, `systemdMinimal`).

If the _Source_ links expect a derivation to have a `pkgs/by-name/{pname[:2]}/{pname}/package.nix`, then moving to `pkgs/by-name/so/sonar-scanner-cli-minimal/package.nix` would actually be better for discoverability.
