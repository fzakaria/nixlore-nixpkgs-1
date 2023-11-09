From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfive: add python bindings
Date: Thu, 09 Nov 2023 19:44:34 +0000
Message-ID: <261150.r1723369813@nixpkgs.nixlore.dev>
In-Reply-To: <261150@nixpkgs.nixlore.dev>
References: <261150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261150#pullrequestreview-1723369813
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, but it seems like the darwin build fails on ofborg, and merging this during ZHF [when darwin currently works](https://hydra.nixos.org/job/nixpkgs/trunk/libfive.x86_64-darwin) is a no-go. Consider either disabling the python import check on darwin, or wait untill after 23.11 has been branched of

Reviewed-by: pbsds <pbsds@users.noreply.github.com>
