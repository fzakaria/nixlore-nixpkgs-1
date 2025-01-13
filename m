From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/eval: run when base branch changed
Date: Mon, 13 Jan 2025 19:54:35 +0000
Message-ID: <372475.rc1913734031@nixpkgs.nixlore.dev>
In-Reply-To: <372475.rc1913644056@nixpkgs.nixlore.dev>
References: <372475@nixpkgs.nixlore.dev> <372475.rc1913644056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372475#discussion_r1913734031
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/edited-base.yml b/.github/workflows/edited-base.yml
> @@ -0,0 +1,46 @@
> +# Instead of adding all the jobs to run on a changed base to "edited.yml", we use this intermediate layer.
> +# This will make it, that in the case of editing the title or description, there will only be a single skipped job
> +# appearing in the checks list, instead of all the jobs below cluttering the output.

Hm, I already have the link to https://github.com/orgs/community/discussions/35058 in `edited.yml`. I added the other link there as well.
