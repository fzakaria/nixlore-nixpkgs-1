From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ISSUE_TEMPLATES: refactor
Date: Fri, 20 Jun 2025 05:57:36 +0000
Message-ID: <418174.rc2158112288@nixpkgs.nixlore.dev>
In-Reply-To: <418174.rc2157815865@nixpkgs.nixlore.dev>
References: <418174@nixpkgs.nixlore.dev> <418174.rc2157815865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418174#discussion_r2158112288
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/04_build_failure.yml b/.github/ISSUE_TEMPLATE/04_build_failure.yml
> @@ -63,22 +64,21 @@ body:
>            You can still open a build failure report, but please say '**No, Hydra cannot reproduce this build failure.**' below.
>          - If there's a https://raw.githubusercontent.com/NixOS/hydra/refs/heads/master/src/root/static/images/emojione-question-2754.svg icon near the package entry, say '**Hydra is currently rebuilding this package.**'
>          - If there's a https://raw.githubusercontent.com/NixOS/hydra/refs/heads/master/src/root/static/images/emojione-stopsign-1f6d1.svg icon near the package entry, then the build job was stopped manually. If this occurs, please coordinate with the [Infrastructure Team](https://matrix.to/#/#infra:nixos.org), and say '**The last build job was manually cancelled.**'
> -        - If Hydra isn't supposed to build the package at all, say '**Hydra doesn’t try to build the package.**'
> +        - If Hydra isn't supposed to build the package at all, say '**Hydra doesn't try to build the package.**'
>        options:
> -        - "Please select the Hydra Status."

There is no default now and you must select status. Previously you can leave value "Please select the Hydra status" and submit it
