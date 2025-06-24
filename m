From: "apgrucza" <apgrucza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sonar-scanner-cli-minimal: init at 7.1.0.4889
Date: Tue, 24 Jun 2025 01:47:01 +0000
Message-ID: <409394.rc2162808624@nixpkgs.nixlore.dev>
In-Reply-To: <409394.rc2157494411@nixpkgs.nixlore.dev>
References: <409394@nixpkgs.nixlore.dev> <409394.rc2157494411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409394#discussion_r2162808624
X-GitHub-Login: apgrucza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sonar-scanner-cli/minimal.nix b/pkgs/by-name/so/sonar-scanner-cli/minimal.nix

By discoverability, I think @SuperSandro2000 meant that anyone working on `sonar-scanner-cli/package.nix` should easily be able to discover the existence of the minimal package (and therefore ensure they don't break it). If the minimal package is in a separate directory, then they might not notice it. However, `sonar-scanner-cli` and `sonar-scanner-cli-minimal` would be alphabetically adjacent, so perhaps that would be good enough?
