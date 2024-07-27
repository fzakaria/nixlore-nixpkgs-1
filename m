From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/check-nixf-tidy.yml: init
Date: Sat, 27 Jul 2024 07:38:12 +0000
Message-ID: <330066.rc1693914703@nixpkgs.nixlore.dev>
In-Reply-To: <330066.patch.81755ffcdecd@nixpkgs.nixlore.dev>
References: <330066@nixpkgs.nixlore.dev> <330066.patch.81755ffcdecd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330066#discussion_r1693914703
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-nixf-tidy.yml b/.github/workflows/check-nixf-tidy.yml
> @@ -0,0 +1,118 @@
> [...]
> +            echo "Not reporting errors again to avoid duplication."
> +            echo # add one empty line
> +          fi
> +
> +          if (( "${#failedFiles[@]}" > 0 )); then
> +            echo "Some new/changed Nix files don't pass nixf-tidy."
> +            echo "See ${{ github.event.pull_request.html_url }}/files for reported errors."
> +            echo "If you believe this is a false positive, ping @Aleksanaa in this PR."

Maybe also CC @inclyc
