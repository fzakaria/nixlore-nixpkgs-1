From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golangci-lint: 1.64.8 -> 2.0.0
Date: Mon, 24 Mar 2025 14:11:52 +0000
Message-ID: <392713.rc2010265681@nixpkgs.nixlore.dev>
In-Reply-To: <392713.rc2010261680@nixpkgs.nixlore.dev>
References: <392713@nixpkgs.nixlore.dev> <392713.rc2010261680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392713#discussion_r2010265681
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
> @@ -36,6 +36,8 @@
>  
>  - NetBox version 4.0.X available as `netbox_4_0` was removed. Please upgrade to `4.2`.
>  
> +- `golangci-lint` has reached `v2`. Please read the changes and view the migration guide [here](https://golangci-lint.run/product/changelog/#200).

The changelog links to the migration guide. I'd rather people view the changelog generally then the migration guide.

Also my concern is the migration guide link may change when a v3 comes out but this changelog item shouldn't ever change.

LMK what you think
