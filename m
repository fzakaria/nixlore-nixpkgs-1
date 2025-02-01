From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] .github/labeler.yml: automatically add backport label for PRs touching `ci/`
Date: Sat, 01 Feb 2025 12:08:52 +0000
Message-ID: <374921.rc1938264011@nixpkgs.nixlore.dev>
In-Reply-To: <374921.patch.15b3e2d0fed9@nixpkgs.nixlore.dev>
References: <374921@nixpkgs.nixlore.dev> <374921.patch.15b3e2d0fed9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374921#discussion_r1938264011
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/labeler-no-sync.yml b/.github/labeler-no-sync.yml
> @@ -0,0 +1,29 @@
> +# This file is used by .github/workflows/labels.yml
> +# This version uses `sync-labels: false`, meaning that a non-match will NOT remove the label
> +
> +"backport: release-24.11":

```suggestion
"backport release-24.11":
```

:joy:
