From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s: k3s_1_29 -> k3s_1_30
Date: Sun, 19 May 2024 03:37:01 +0000
Message-ID: <311692.c2119085859@nixpkgs.nixlore.dev>
In-Reply-To: <311692@nixpkgs.nixlore.dev>
References: <311692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311692#issuecomment-2119085859
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lets go ahead and get the docs done up with this PR since it is most relevant, at least the release notes for 24.05 since branch off is in 4 days. Something like: 

- `k3s`: has been updated to version [v1.30](https://github.com/k3s-io/k3s/releases/tag/v1.30.0%2Bk3s1), previous supported versions are available under release specific names (e.g. k3s_1_27, k3s_1_28, and k3s_1_29) and present to help you migrate to the latest supported version. See [changelog and upgrade notes](https://github.com/kubernetes/kubernetes/blob/master/CHANGELOG/CHANGELOG-1.30.md#changelog-since-v1290) for more information. 

I also propose that we go ahead and remove 1.26 as it has been considered EOL for about 2 months now and would not need to be included in 24.05. This would leave a good upgrade path for 23.11 to 24.05 as current k3s on 23.11 is 1.27 and would allow anyone upgrading to be able to step 1.27 -> 1.28 -> 1.29 -> 1.30.
