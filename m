From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{rippled,rippleDataApi}: drop
Date: Tue, 11 Feb 2025 21:43:06 +0000
Message-ID: <374568.rc1951651036@nixpkgs.nixlore.dev>
In-Reply-To: <374568.rc1951562014@nixpkgs.nixlore.dev>
References: <374568@nixpkgs.nixlore.dev> <374568.rc1951562014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374568#discussion_r1951651036
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
> @@ -4,6 +4,10 @@
> 
> +- `services.rippled` has been removed, as `rippled` was broken and had not been updated since 2022.
> +
> +- `services.rippleDataApi` has been removed, as `ripple-data-api` was broken and had not been updated since 2022.
> +

True, though I'm not sure when Valentin can get to finishing that (not sure why it's it was marked as a draft tbh, it seemed mostly okay), and I think it's more important to not have NixOS changes in the packages release notes (as in this PR), rather than the other way around (which was the standard until recently).

Alternatively, would you be interested to finish Valentin's PR? :D
