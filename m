From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limesurvey: drop default encryption key and nonce
Date: Fri, 28 Jun 2024 21:43:01 +0000
Message-ID: <322585.r2149037465@nixpkgs.nixlore.dev>
In-Reply-To: <322585@nixpkgs.nixlore.dev>
References: <322585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322585#pullrequestreview-2149037465
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> Thanks, I'm now using your commit, with an extra trim for file_get_contents.

Thanks! I did the same at some point while working on it but I forgot to include it in the change I published.

Anyway I believe the PR is in good shape now, I'm going to merge it. I do not think we will get more feedback.

I will take a look at `services.limesurvey.database.passwordFile` in a subsequent PR this week-end.

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
