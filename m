From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nf-core: init at 2.12.1
Date: Fri, 16 Aug 2024 07:50:41 +0000
Message-ID: <286496.c2293010574@nixpkgs.nixlore.dev>
In-Reply-To: <286496@nixpkgs.nixlore.dev>
References: <286496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286496#issuecomment-2293010574
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edmundmiller now I see that ofborg attempted to build the new packages you added, and at least 1 of them failed... Here's what I saw:

https://github.com/NixOS/nixpkgs/pull/286496/checks?check_run_id=28842646035

Could you please check that?

Just to make sure, I recommend you to rebase your PR on latest `master` branch, as the build in CI was tested against latest `master`, and the failure we see could be due to a dependency that got updated on branch `master`, but not on your local checkout. It could also be that there are fixes for these tests at upstream's yet unreleased commits.

Please also note that I assume you test the builds locally before you push. You should also test functionality as well.

On 16 August 2024 6:04:22 GMT+03:00, Edmund Miller ***@***.***> wrote:
>@edmundmiller requested your review on: NixOS/nixpkgs#286496 nf-core: init at 2.12.1.
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/286496#event-13905273551
>You are receiving this because your review was requested.
>
>Message ID: ***@***.***>
