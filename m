From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-directory-connector: init GUI at 2023.10.0
Date: Mon, 29 Jan 2024 12:38:17 +0000
Message-ID: <284623.c1914613594@nixpkgs.nixlore.dev>
In-Reply-To: <284623@nixpkgs.nixlore.dev>
References: <284623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284623#issuecomment-1914613594
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One question though, why that directory?
> The contribution guide states to use pkgs/by-name/so/some-package

We can't use callPackages on that and the new CI job is also not failing because that is an exception ~~but I think we don't need to move it back into the old pkgs~~. We need, that doesn't work.
