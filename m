From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: refactor lib.attrsets.{mapAttrs', mapAttrsToList} and mapAttrs'' in the strongswan-swanctl module
Date: Thu, 08 May 2025 07:40:57 +0000
Message-ID: <403581.r2824132926@nixpkgs.nixlore.dev>
In-Reply-To: <403581@nixpkgs.nixlore.dev>
References: <403581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403581#pullrequestreview-2824132926
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Very nice, merging :rocket: 

As you can see here the nrThunks also got down by 80k (-0.1%) with a high confidence (low p_value) https://github.com/NixOS/nixpkgs/actions/runs/14899722996?pr=403581
I eagerly waited to see the performance report working for our ci again. :smile: 
So this is the first PR that confirms it.

Reviewed-by: hsjobeki <hsjobeki@users.noreply.github.com>
