From: "Dan-Theriault" <Dan-Theriault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor tailscale nginx-auth module
Date: Wed, 20 Mar 2024 14:38:14 +0000
Message-ID: <293954.c2009729833@nixpkgs.nixlore.dev>
In-Reply-To: <293954@nixpkgs.nixlore.dev>
References: <293954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293954#issuecomment-2009729833
X-GitHub-Login: Dan-Theriault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you both for reviewing.

> Good news! Thanks for bringing this to attention.
> 
> Do you think it would make sense to wait for results of the upstream issue you linked? I.e. merging this before a rename means, that the program is confusingly still called tailscale-nginx-auth and that it's missing the '/auth-forward' endpoint, suggested in [tailscale/tailscale#4680](https://github.com/tailscale/tailscale/issues/4680).

[Caddy](https://caddyserver.com/docs/caddyfile/directives/forward_auth#tailscale) officially documents support for the feature. Their suggested workaround for lacking `/auth-forward` is just three lines of caddy config. I don't think that should prevent this from going ahead. The confusing program name is really the worst bit.

The current upstream situation isn't ideal, but I think it's good enough. There have not been many signs of life on the upstream ticket in the past year, and it is unclear to me if/when improvements are coming.
