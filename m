From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{rippled,rippleDataApi}: drop
Date: Tue, 11 Feb 2025 20:33:10 +0000
Message-ID: <374568.rc1951562014@nixpkgs.nixlore.dev>
In-Reply-To: <374568.patch.f0726244095f@nixpkgs.nixlore.dev>
References: <374568@nixpkgs.nixlore.dev> <374568.patch.f0726244095f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374568#discussion_r1951562014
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

These are the [new](https://github.com/NixOS/nixpkgs/pull/371930) packages-specific release notes, so it's not the right place for NixOS modules changes like this, which should go to https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md instead.

@christoph-heiss Could you fix this with a follow-up PR?
