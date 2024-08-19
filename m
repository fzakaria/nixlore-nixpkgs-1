From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide: support structuredAttrs in setup hooks (part 2)
Date: Mon, 19 Aug 2024 00:21:24 +0000
Message-ID: <335666.rc1721097703@nixpkgs.nixlore.dev>
In-Reply-To: <335666.patch.f96e20895fbb@nixpkgs.nixlore.dev>
References: <335666@nixpkgs.nixlore.dev> <335666.patch.f96e20895fbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335666#discussion_r1721097703
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bm/bmake/setup-hook.sh b/pkgs/by-name/bm/bmake/setup-hook.sh
> @@ -85,9 +80,9 @@ bmakeDistPhase() {
>      fi
>  
>      # Old bash empty array hack

Well I think this comment became outdated
