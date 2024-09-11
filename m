From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] excalidraw_export: init at v1.1.0
Date: Wed, 11 Sep 2024 00:00:23 +0000
Message-ID: <341078.c2342359942@nixpkgs.nixlore.dev>
In-Reply-To: <341078@nixpkgs.nixlore.dev>
References: <341078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341078#issuecomment-2342359942
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a preference to using buildNpmPackage? If yes, I have no issue converting this.

Yes, there seems to be consensus among Node-involved Nixpkgs maintainers that we should avoid adding new packages to `nodePackages`. (c.f. https://github.com/NixOS/nixpkgs/issues/229475)
