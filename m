From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: add zizmor check and configuration
Date: Mon, 07 Apr 2025 22:15:12 +0000
Message-ID: <396451.rc2032083782@nixpkgs.nixlore.dev>
In-Reply-To: <396451.rc2031793058@nixpkgs.nixlore.dev>
References: <396451@nixpkgs.nixlore.dev> <396451.rc2031793058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396451#discussion_r2032083782
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/zizmor.yml b/.github/workflows/zizmor.yml
> @@ -0,0 +1,35 @@
> +name: Check GitHub Actions with zizmor
> +
> +on:
> +  push:
> +    branches: ["master", "release-**", "staging-**"]

> Otherwise we risk having people merge stuff into haskell-updates or python-updates accidentally and then block those big PRs.

Can you explain why the `push` output *not* being on these branches would potentially block them? I presume this only would happen when we enable the required checks to merge PRs...?
