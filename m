From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.mitmproxy: fix build, minor cleanups
Date: Wed, 17 Jan 2024 21:59:39 +0000
Message-ID: <281297.r1828270941@nixpkgs.nixlore.dev>
In-Reply-To: <281297@nixpkgs.nixlore.dev>
References: <281297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281297#pullrequestreview-1828270941
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Output of nixpkgs-review : 
2 packages marked as broken and skipped:
python312Packages.mitmproxy python312Packages.mitmproxy.dist

6 packages built:
mitmproxy mitmproxy.dist mitmproxy2swagger mitmproxy2swagger.dist wapiti wapiti.dist

The python312 have dependencies that are marked as broken.

Due to this dependency being marked as broken.
> error: Package ‘python3.12-pbr-6.0.0’ in /home/akechi/nixpkgs-upstream/pkgs/development/python-modules/pbr/default.nix:33 is marked as broken, refusing to evaluate.

Reviewed-by: AkechiShiro <AkechiShiro@users.noreply.github.com>
