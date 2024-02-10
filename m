From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_k3s:_k3s=5F1=5F27_=E2=86=92_k3s=5F1=5F28?=
Date: Sat, 10 Feb 2024 14:14:23 +0000
Message-ID: <287344.c1937017689@nixpkgs.nixlore.dev>
In-Reply-To: <287344@nixpkgs.nixlore.dev>
References: <287344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287344#issuecomment-1937017689
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we just missed the window to make `k3s = k3s_1_28` for NixOS 23.11, I don't think there is any reason we could not go with `k3s = k3s_1_29` for current unstable, but I know that has implications for anyone running a cluster currently as they will suddenly jump two major versions with potential breaking changes.

I think we could bump to `k3s_1_28` first, then, a week or two later, bump to `k3s_1_29`. Such as who ever is using `nixos-unstable` will have a smooth upgrade. I personally only use latest directly. And I have no use for 'stable'. I'm only doing this for others.

Started a PR for the bump, if you are okay about this, just approve it and let's get it merged. Because I don't think it makes sense to delay this anymore. As delaying makes this issue of versions being out of sync worse.

#287782
