From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonarr: build from source
Date: Sat, 06 Apr 2024 03:20:20 +0000
Message-ID: <291640.rc1554511306@nixpkgs.nixlore.dev>
In-Reply-To: <291640@nixpkgs.nixlore.dev>
References: <291640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291640#discussion_r1554511306
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sonarr/buildprops.patch b/pkgs/by-name/so/sonarr/buildprops.patch

Instead of a patch, these could be done with `-p:PropName=Value` args, as that overrides any props set in config.

Don't know if it'd be easier to do that or maintain a patch.
