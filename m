From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/auto-merge{,-enable,-abort}: init
Date: Thu, 19 Oct 2023 11:17:22 +0000
Message-ID: <261800.rc1365331524@nixpkgs.nixlore.dev>
In-Reply-To: <261800.rc1363652360@nixpkgs.nixlore.dev>
References: <261800@nixpkgs.nixlore.dev> <261800.rc1363652360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261800#discussion_r1365331524
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/auto-merge-abort.yml b/.github/workflows/auto-merge-abort.yml
> @@ -0,0 +1,27 @@
> +# This action aborts auto-merging by removing the label
> +# when changes are pushed.

In the github API, you can specify the sha hash to merge: https://docs.github.com/en/free-pro-team@latest/rest/pulls/pulls?apiVersion=2022-11-28#merge-a-pull-request
This means you can make sure that the PR was not updated with newer content than what your current state was.
