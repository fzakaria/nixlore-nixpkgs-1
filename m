From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] blanket: 0.6.0 -> 0.7.0
Date: Thu, 02 May 2024 00:48:09 +0000
Message-ID: <308159.c2089350108@nixpkgs.nixlore.dev>
In-Reply-To: <308159@nixpkgs.nixlore.dev>
References: <308159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308159#issuecomment-2089350108
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`staging` and `staging-next` are used to test changes that require many rebuilds and testing, and this PR by itself doesn't meet the criteria for targeting staging-next.
The most preferable branch would have been `gnome-46` branch, but it is not maintained anymore.

So, moving on, as amaxine suggests this can be targeted to staging next. @afh, can you [rebase and retarget](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging) this to staging next? I would recommend marking this as draft first, one small mistake can start a mass ping.
