From: "apgrucza" <apgrucza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sonar-scanner-cli-minimal: init at 7.1.0.4889
Date: Fri, 20 Jun 2025 05:04:30 +0000
Message-ID: <409394.rc2158054374@nixpkgs.nixlore.dev>
In-Reply-To: <409394.rc2157494411@nixpkgs.nixlore.dev>
References: <409394@nixpkgs.nixlore.dev> <409394.rc2157494411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409394#discussion_r2158054374
X-GitHub-Login: apgrucza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sonar-scanner-cli/minimal.nix b/pkgs/by-name/so/sonar-scanner-cli/minimal.nix

> Do we want to just move this to `pkgs/by-name/so/sonar-scanner-cli-minimal/package.nix` so we don't need to touch `pkgs/top-level/all-packages.nix`?

Would moving it out to a separate directory (`sonar-scanner-cli-minimal`) decrease discoverability of the Java modules list, and go against what @SuperSandro2000 was trying to achieve?
