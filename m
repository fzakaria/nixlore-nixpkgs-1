From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/labels: manage first-time contribution labels
Date: Sun, 22 Jun 2025 16:08:33 +0000
Message-ID: <417916.rc2160392217@nixpkgs.nixlore.dev>
In-Reply-To: <417916.rc2155189684@nixpkgs.nixlore.dev>
References: <417916@nixpkgs.nixlore.dev> <417916.rc2155189684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417916#discussion_r2160392217
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -222,6 +222,7 @@ jobs:
>                        '12.approvals: 2': approvals.size == 2,
>                        '12.approvals: 3+': approvals.size >= 3,
>                        '12.approved-by: package-maintainer': Array.from(maintainers).some(m => approvals.has(m)),
> +                      '12. first-time contribution': pull_request.author_association == 'FIRST_TIME_CONTRIBUTOR',

> * This label has too much whitespace! We could change it to `12.first-time contribution` _with_ this PR - and then shutdown the other bot.

Do you still plan to rename the label to remove the whitespace, or postpone that for another PR after we've seen this working?
