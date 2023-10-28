From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drawio: unbreak on darwin
Date: Sat, 28 Oct 2023 00:09:00 +0000
Message-ID: <262081.c1783627936@nixpkgs.nixlore.dev>
In-Reply-To: <262081@nixpkgs.nixlore.dev>
References: <262081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262081#issuecomment-1783627936
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 262081` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- pandoc-drawio-filter
- pandoc-drawio-filter.dist
- python310Packages.mkdocs-drawio-exporter
- python310Packages.mkdocs-drawio-exporter.dist
- python311Packages.mkdocs-drawio-exporter
- python311Packages.mkdocs-drawio-exporter.dist

  1 package built:

- drawio
