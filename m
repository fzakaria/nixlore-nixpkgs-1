From: "venikx" <venikx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] excalidraw_export: init at v1.1.0
Date: Wed, 11 Sep 2024 16:55:08 +0000
Message-ID: <341078.c2344188419@nixpkgs.nixlore.dev>
In-Reply-To: <341078@nixpkgs.nixlore.dev>
References: <341078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341078#issuecomment-2344188419
X-GitHub-Login: venikx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is there a preference to using buildNpmPackage? If yes, I have no issue converting this.
> 
> Yes, there seems to be consensus among Node-involved Nixpkgs maintainers that we should avoid adding new packages to `nodePackages`. (c.f. #229475)

Updated to use `buildNpmPackage` instead of the `node2nix` stuff.
