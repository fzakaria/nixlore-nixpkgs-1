From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/labels: manage first-time contribution labels
Date: Sun, 22 Jun 2025 11:52:05 +0000
Message-ID: <417916.rc2160313680@nixpkgs.nixlore.dev>
In-Reply-To: <417916.rc2160166765@nixpkgs.nixlore.dev>
References: <417916@nixpkgs.nixlore.dev> <417916.rc2160166765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417916#discussion_r2160313680
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -221,35 +217,38 @@ jobs:
> [...]
> -                    }))
> +                  // Manage the labels
> +                  const after = Object.assign(
> +                    {},
> +                    before,
> +                    // Older eval runs produce an array of labels to set, which doesn't work with
> +                    // the new object-based approach. That's not a problem, because they have been
> +                    // set after that eval run already.

Yes, much better wording!
