From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_20: 20.11.1 -> 20.12.0
Date: Wed, 03 Apr 2024 23:51:07 +0000
Message-ID: <299327.c2035819843@nixpkgs.nixlore.dev>
In-Reply-To: <299327@nixpkgs.nixlore.dev>
References: <299327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299327#issuecomment-2035819843
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, sorry for the delay

>I notice this was merged into staging and not master.

yes, I usually send `nodejs_20` to staging, because building it locally is resource intensive, and it may hurt contributors that use `master` branch. However, security releases always land in `master` first.

>What's the workflow for promoting this to master?

Do you mean the `staging` workflow? I think it's documented in [RFC 26](https://github.com/NixOS/rfcs/blob/master/rfcs/0026-staging-workflow.md) and [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#flow-of-merged-pull-requests). 

>is there a timeline to promote to master?

The previous `staging-next` branch was merged [a couple of days ago](https://github.com/NixOS/nixpkgs/pull/298548). So, I expect this to land in `master` during the week of April 15.

btw, is there anything in this version that could have been better if it landed in `master` first?
