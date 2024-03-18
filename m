From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis-bin: init at 5.0.0
Date: Mon, 18 Mar 2024 15:21:59 +0000
Message-ID: <296679.rc1528769493@nixpkgs.nixlore.dev>
In-Reply-To: <296679.rc1528761665@nixpkgs.nixlore.dev>
References: <296679@nixpkgs.nixlore.dev> <296679.rc1528761665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296679#discussion_r1528769493
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/ocis/package.nix b/pkgs/by-name/oc/ocis/package.nix

Having this as `pkgs.ocis` would mean we can easily replace it with the source package once the issues building it are resolved.

This depends on whether we would want to keep both `pkgs.ocis` and `pkgs.ocis-bin`, or only maintain one.
