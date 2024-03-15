From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/resolvconf: add `::1` as local dns resolver
Date: Fri, 15 Mar 2024 17:04:32 +0000
Message-ID: <296159.c2000084266@nixpkgs.nixlore.dev>
In-Reply-To: <296159@nixpkgs.nixlore.dev>
References: <296159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296159#issuecomment-2000084266
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we can stay on the safe side and guard that behind `networking.enableIPv6`?

Edit: even though, it **should** fallback to the other hosts. But the more I touch glibc, the more conservative I get.
