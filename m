From: "apgrucza" <apgrucza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sonar-scanner-cli-minimal: init at 7.1.0.4889
Date: Thu, 19 Jun 2025 10:09:49 +0000
Message-ID: <409394.c2987521417@nixpkgs.nixlore.dev>
In-Reply-To: <409394@nixpkgs.nixlore.dev>
References: <409394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409394#issuecomment-2987521417
X-GitHub-Login: apgrucza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM but I usually write the modules into the package file itself to make it easier to discover and know about it as jre usually is not the minimal variant,

@SuperSandro2000 I've now moved them out of `all-packages.nix` and into `pkgs/by-name/so/sonar-scanner-cli/minimal.nix` which is a pattern that is used in several other places.
