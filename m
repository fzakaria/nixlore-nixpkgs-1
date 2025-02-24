From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{rippled,rippleDataApi}: drop
Date: Mon, 24 Feb 2025 10:44:29 +0000
Message-ID: <374568.rc1967392350@nixpkgs.nixlore.dev>
In-Reply-To: <374568.rc1951562014@nixpkgs.nixlore.dev>
References: <374568@nixpkgs.nixlore.dev> <374568.rc1951562014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374568#discussion_r1967392350
X-GitHub-Login: bjornfor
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

Friendly reminder that the release note entries about `services.{ripple,rippleDataApi}` are still in Nixpkgs and not NixOS' release notes.
