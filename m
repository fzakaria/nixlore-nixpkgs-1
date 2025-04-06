From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: add zizmor check and configuration
Date: Sun, 06 Apr 2025 00:41:36 +0000
Message-ID: <396451.rc2030002639@nixpkgs.nixlore.dev>
In-Reply-To: <396451.rc2030002222@nixpkgs.nixlore.dev>
References: <396451@nixpkgs.nixlore.dev> <396451.rc2030002222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396451#discussion_r2030002639
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/zizmor.yml b/.github/workflows/zizmor.yml
> @@ -0,0 +1,33 @@
> [...]
> +    steps:
> +      - name: Checkout repository
> +        uses: actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683 # v4.2.2
> +        with:
> +          persist-credentials: false
> +
> +      - name: Install the latest version of uv
> +        uses: astral-sh/setup-uv@0c5e2b8115b80b4c7c5ddf6ffdd634974642d182 # v5.4.1

I forgot to run it after adding this workflow... damnit. You wouldn't expect that given it came from [the tool's documentation](https://woodruffw.github.io/zizmor/usage/#use-in-github-actions)!

Will fix before merge.
