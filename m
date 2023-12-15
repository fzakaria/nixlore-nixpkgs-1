From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{sysctl,caddy}: improvements for `net.core.wmem_max`
Date: Fri, 15 Dec 2023 00:27:32 +0000
Message-ID: <274110.r1782959201@nixpkgs.nixlore.dev>
In-Reply-To: <274110@nixpkgs.nixlore.dev>
References: <274110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274110#pullrequestreview-1782959201
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

In the long run, we should consider moving that custom option type into `lib.types`, as I see quite some value in having such /highest int value on conflict/ type in general.

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
