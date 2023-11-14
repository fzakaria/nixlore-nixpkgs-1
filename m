From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/transmission: fixes #258793
Date: Tue, 14 Nov 2023 14:37:04 +0000
Message-ID: <267319.r1729889662@nixpkgs.nixlore.dev>
In-Reply-To: <267319@nixpkgs.nixlore.dev>
References: <267319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267319#pullrequestreview-1729889662
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> An alternative would be to only BindReadOnlyPaths="/run/systemd/resolve" when services.resolved.enable == true, but IMHO it's too much a special case

Makes sense, that also doesn't scale when lots of modules are interacting with each other.

Reviewed-by: rnhmjoj <rnhmjoj@users.noreply.github.com>
