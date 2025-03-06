From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Squid: 6.13 -> 7.0.1
Date: Thu, 06 Mar 2025 16:10:01 +0000
Message-ID: <384972.rc1983655614@nixpkgs.nixlore.dev>
In-Reply-To: <384972.rc1983564332@nixpkgs.nixlore.dev>
References: <384972@nixpkgs.nixlore.dev> <384972.rc1983564332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384972#discussion_r1983655614
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
> @@ -4,6 +4,13 @@
> 
> +- `services.rippled` has been removed, as `rippled` was broken and had not been updated since 2022.
> +
> +- `services.rippleDataApi` has been removed, as `ripple-data-api` was broken and had not been updated since 2022.
> +

This appears to be an artifact of the rebase on `main`, the release notes had a merge conflict beforehand. I can try to remove it
