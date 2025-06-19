From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sonar-scanner-cli-minimal: init at 7.1.0.4889
Date: Thu, 19 Jun 2025 18:25:50 +0000
Message-ID: <409394.rc2157494411@nixpkgs.nixlore.dev>
In-Reply-To: <409394.patch.cbb1618779b9@nixpkgs.nixlore.dev>
References: <409394@nixpkgs.nixlore.dev> <409394.patch.cbb1618779b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409394#discussion_r2157494411
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sonar-scanner-cli/minimal.nix b/pkgs/by-name/so/sonar-scanner-cli/minimal.nix

Do we want to just move this to `pkgs/by-name/so/sonar-scanner-cli-minimal/package.nix` so we don't need to touch `pkgs/top-level/all-packages.nix`?

I think the bonus is that the _Source_ link on the Nixpkgs browser will point to the file itself.
