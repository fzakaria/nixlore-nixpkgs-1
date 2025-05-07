From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: refactor lib.attrsets.{mapAttrs', mapAttrsToList} and mapAttrs'' in the strongswan-swanctl module
Date: Wed, 07 May 2025 17:20:38 +0000
Message-ID: <403581.r2822592159@nixpkgs.nixlore.dev>
In-Reply-To: <403581@nixpkgs.nixlore.dev>
References: <403581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403581#pullrequestreview-2822592159
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looking lgtm.
My only request you make the commit message and PR title more accurate ?

Something along the lines:
> lib: avoid unnecessary string conversions in lib.{mapAttrs', mapAttrsToList}

Such that by reading the commit message it is clear which functions behavior was changed.


EDIT: changed commit sugggestion wording from "simplify"
