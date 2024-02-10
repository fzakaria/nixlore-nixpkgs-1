From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: k3s_1_27 -> k3s_1_28
Date: Sat, 10 Feb 2024 15:15:34 +0000
Message-ID: <287782.r1873727794@nixpkgs.nixlore.dev>
In-Reply-To: <287782@nixpkgs.nixlore.dev>
References: <287782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287782#pullrequestreview-1873727794
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Upgrade notes for moving from k3s 1.27 -> 1.28: [1.28 Change Log](https://github.com/kubernetes/kubernetes/blob/master/CHANGELOG/CHANGELOG-1.28.md#changelog-since-v1270). 

Mostly a few deprecations and a behavior change to be aware of for those that upgrade. 

Otherwise, LGTM.

Reviewed-by: wrmilling <wrmilling@users.noreply.github.com>
