From: "teatwig" <teatwig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.lib4sbom: 0.7.2 -> 0.7.3
Date: Sun, 18 Aug 2024 05:28:22 +0000
Message-ID: <335496.r2244215608@nixpkgs.nixlore.dev>
In-Reply-To: <335496@nixpkgs.nixlore.dev>
References: <335496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335496#pullrequestreview-2244215608
X-GitHub-Login: teatwig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Generating SBOM reports with cve-bin-tool works with the new version.

Result of `nixpkgs-review pr 335496` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- cve-bin-tool
- cve-bin-tool.dist
- python311Packages.lib4sbom
- python311Packages.lib4sbom.dist
- python312Packages.lib4sbom
- python312Packages.lib4sbom.dist

Reviewed-by: teatwig <teatwig@users.noreply.github.com>
