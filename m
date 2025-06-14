From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflow/labels: switch to a scheduled trigger
Date: Sat, 14 Jun 2025 21:53:32 +0000
Message-ID: <416808.rc2147352326@nixpkgs.nixlore.dev>
In-Reply-To: <416808.patch.4d537009c6d2@nixpkgs.nixlore.dev>
References: <416808@nixpkgs.nixlore.dev> <416808.patch.4d537009c6d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416808#discussion_r2147352326
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -6,12 +6,16 @@
> [...]
> -    workflows:
> -      - Review dismissed
> -      - Review submitted
> -    types: [completed]
> +  workflow_dispatch:
> +    inputs:
> +      updatedWithin:
> +        description: 'Updated within [h]'

`[h]` means hours here.
