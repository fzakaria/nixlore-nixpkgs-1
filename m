From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/check-by-name: Limited and exponential retries
Date: Mon, 27 Nov 2023 22:53:02 +0000
Message-ID: <270496.rc1406866147@nixpkgs.nixlore.dev>
In-Reply-To: <270496.patch.5e0644896dce@nixpkgs.nixlore.dev>
References: <270496@nixpkgs.nixlore.dev> <270496.patch.5e0644896dce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270496#discussion_r1406866147
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-by-name.yml b/.github/workflows/check-by-name.yml

It might also be worth it to slap a `timeout-minutes` on the job too (https://docs.github.com/en/actions/using-workflows/workflow-syntax-for-github-actions#jobsjob_idtimeout-minutes) -- something like `10` minutes seems sane to me, but I suppose anything less than the default of 6 hours would be good :laughing:
