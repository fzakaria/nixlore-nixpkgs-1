From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/auto-merge{,-enable,-abort}: init
Date: Wed, 18 Oct 2023 10:44:20 +0000
Message-ID: <261800.rc1363655583@nixpkgs.nixlore.dev>
In-Reply-To: <261800.patch.1d0de5bd685c@nixpkgs.nixlore.dev>
References: <261800@nixpkgs.nixlore.dev> <261800.patch.1d0de5bd685c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261800#discussion_r1363655583
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/auto-merge-enable.yml b/.github/workflows/auto-merge-enable.yml
> @@ -0,0 +1,37 @@
> +# This action ensures the "auto-merge" label can only by used

Let's use this thread to bikeshed label name :P

My suggestion: "merge-on-green" or something along those lines, which attempts to state the condition for the merge to happen automatically.
