From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: add zizmor check and configuration
Date: Mon, 07 Apr 2025 22:13:28 +0000
Message-ID: <396451.rc2032082210@nixpkgs.nixlore.dev>
In-Reply-To: <396451.rc2031770918@nixpkgs.nixlore.dev>
References: <396451@nixpkgs.nixlore.dev> <396451.rc2031770918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396451#discussion_r2032082210
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/zizmor.yml b/.github/zizmor.yml
> @@ -0,0 +1,46 @@
> [...]
> +  # https://woodruffw.github.io/zizmor/audits/#github-env
> +  github-env:
> +    ignore:
> +      - check-nixf-tidy.yml:23
> +      - check-nixf-tidy.yml:31
> +      - keep-sorted.yml:25
> +      - nix-parse-v2.yml:21
> +      - nixpkgs-vet.yml:42

Do *step* outputs exist? I was under the assumption that [only *job* outputs exist](https://docs.github.com/en/actions/writing-workflows/choosing-what-your-workflow-does/passing-information-between-jobs), which migrating to would require making more changes to the workflows than I'd like to do here; perhaps in a followup PR.
