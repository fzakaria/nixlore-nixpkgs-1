From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/check-nixf-tidy.yml: init
Date: Fri, 26 Jul 2024 23:15:50 +0000
Message-ID: <330066.rc1693684031@nixpkgs.nixlore.dev>
In-Reply-To: <330066.rc1693505468@nixpkgs.nixlore.dev>
References: <330066@nixpkgs.nixlore.dev> <330066.rc1693505468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330066#discussion_r1693684031
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-nixf-tidy.yml b/.github/workflows/check-nixf-tidy.yml
> @@ -0,0 +1,97 @@
> +name: Check changed Nix files with nixf-tidy (experimental)
> +
> +on:
> +  pull_request_target:

GitHub Actions is a fickle beast: https://github.com/NixOS/nixpkgs/blob/d2a2dbc06347b4c5e30dd258743f6b3cae30d985/.github/workflows/check-by-name.yml#L8C1-L8C103
