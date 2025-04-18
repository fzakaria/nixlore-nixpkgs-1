From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_18: drop due to upstream EOL
Date: Fri, 18 Apr 2025 12:17:17 +0000
Message-ID: <399426.rc2050542424@nixpkgs.nixlore.dev>
In-Reply-To: <399426.rc2048614661@nixpkgs.nixlore.dev>
References: <399426@nixpkgs.nixlore.dev> <399426.rc2048614661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399426#discussion_r2050542424
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
> @@ -187,6 +187,8 @@
>  
>  - `nodejs_latest` was updated from 23.x to 24.x. `nodejs_23` has been removed in favor of `nodejs_24`.
>  
> +- `nodejs_18` package was removed due to upcoming upstream End-of-Life in April 2025.

I think the "upcoming" is superfluous, as "April 2025" makes it clear whether it's upcoming or in the past
